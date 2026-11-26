open! Bonsai_web.Cont
open Components.Ui
open Components.Background

let render_banner graph =
  let content_dims, content_attr = measure_el graph in
  let bg_dims, bg_attr = measure_el graph in
  let bg = background content_dims bg_dims graph in
  Bonsai.map3 content_attr bg_attr bg ~f:(fun content_attr bg_attr bg ->
      Vdom.Node.div
        ~attrs:[ Vdom.Attr.class_ "banner" ]
        [
          Vdom.Node.div
            ~attrs:[ content_attr; Vdom.Attr.id "banner-content" ]
            [
              Vdom.Node.h1 [ Vdom.Node.text "Aaron Hung" ];
              Vdom.Node.h6
                [ Vdom.Node.text "Problem Solver. Researcher. Engineer." ];
            ];
          Vdom.Node.div ~attrs:[ bg_attr; Vdom.Attr.class_ "banner-bg" ] [ bg ];
          Vdom.Node.div
            ~attrs:[ Vdom.Attr.class_ "banner-bg-overlay" ]
            [
              Vdom.Node.div
                [
                  Vdom.Node.a
                    ~attrs:
                      [
                        Vdom.Attr.class_ "button secondary";
                        Vdom.Attr.href
                          "https://www.linkedin.com/in/chia-chien-hung/";
                        Vdom.Attr.target "_blank";
                        Vdom.Attr.create "aria-label" "LinkedIn";
                      ]
                    [ linkedin_icon () ];
                  Vdom.Node.a
                    ~attrs:[ Vdom.Attr.class_ "button primary" ]
                    [ Vdom.Node.text "Resume" ];
                  Vdom.Node.a
                    ~attrs:
                      [
                        Vdom.Attr.class_ "button secondary";
                        Vdom.Attr.href "https://github.com/i3ta";
                        Vdom.Attr.target "_blank";
                        Vdom.Attr.create "aria-label" "GitHub";
                      ]
                    [ github_icon () ];
                ];
              Vdom.Node.a
                ~attrs:
                  [
                    Vdom.Attr.href "#about";
                    Vdom.Attr.create "aria-label" "Go to About";
                  ]
                [ chevron_down_icon () ];
            ];
        ])

let render_about _graph =
  Bonsai.return
    (Vdom.Node.section
       ~attrs:[ Vdom.Attr.id "about"; Vdom.Attr.class_ "grid-container" ]
       [
         Vdom.Node.div
           ~attrs:[ Vdom.Attr.class_ "adaptive-grid" ]
           [
             Vdom.Node.div
               ~attrs:[ Vdom.Attr.class_ "text grid-2" ]
               [
                 Vdom.Node.h6 [ Vdom.Node.text "About Me" ];
                 Vdom.Node.h2 [ Vdom.Node.text "Me, today." ];
                 Vdom.Node.div
                   [
                     Vdom.Node.p
                       [
                         Vdom.Node.text
                           "Hi! I'm a 4th year computer science + biochemistry \
                            student at Georgia Tech. I specialize in writing \
                            fast C++ code, but also dabble in machine \
                            learning, full stack development. and the \
                            occasional pinch of biotechnology.";
                       ];
                     Vdom.Node.p
                       [
                         Vdom.Node.text
                           "One may wonder why I chose these two majors. Great \
                            question! In my opinion, technological \
                            improvements in the next decade will be decided by \
                            those who are experts in multiple areas. While \
                            multiple experts working together can produce \
                            something great, it takes people who know both \
                            areas personally to fully bridge the gap. And \
                            while I may not be working on groundbreaking ML \
                            models for healthcare, it is a direction I aspire \
                            to one day be a part of.";
                       ];
                     Vdom.Node.p
                       [
                         Vdom.Node.text
                           "In the meantime, I will continue to do things in \
                            the only way I know how: fast. I strive for \
                            efficiency in everything that I do. Sometimes that \
                            looks like a C++ program with zero overhead; other \
                            times, it looks like me sprinting between a \
                            chemistry lab and teaching students about caching. \
                            It’s a bit of a juggling act, and my runtime can \
                            get pretty hectic, but the challenge of keeping \
                            all those plates spinning is what keeps things \
                            interesting.";
                       ];
                   ];
               ];
             Vdom.Node.create "img"
               ~attrs:[ Vdom.Attr.src "assets/IMG_0729.jpg" ]
               [];
           ];
       ])

let work_experiences =
  [
    {
      title = "Head Teaching Assistant";
      company = "Georgia Tech CS 2200";
      duration = "August 2026 - Present";
      description =
        "Manage team of 20+ TAs teaching ~330 students low level computer \
         architecture; writing exams, homeworks, and projects for students to \
         do and helping them learn critical low-level and systems design \
         concepts.";
    };
    {
      title = "Software Engineering Intern";
      company = "Hudson River Trading";
      duration = "May 2026 - August 2026";
      description =
        "Built C++ and Python components for live order-routing/execution \
         systems and monitoring & alerting tooling. Debugged and extended \
         legacy trading infrastructure, tracing issues through complex, \
         high-throughput codepaths. Designed and implemented new internal data \
         flows to support additional monitoring and trading use cases.";
    };
    {
      title = "Senior Teaching Assistant";
      company = "Georgia Tech CS 2200";
      duration = "August 2025 - May 2026";
      description = "";
    };
    {
      title = "Software Engineering Lead";
      company = "Molecular Evolution Core Lab, Georgia Tech";
      duration = "May 2024 - May 2026";
      description =
        "Led a 15-engineer team architecting 5 modular LIMS platforms \
         (Express/TypeScript backend, React/Vite/Tailwind frontend) with RBAC \
         and GT SSO, providing HIPAA-grade data security for research labs. \
         Migrated legacy databases and refactored systems, cutting maintenance \
         time 8x and eliminating production crashes. Built CI/CD pipelines \
         (GitHub Actions + Docker) for continuous delivery and reproducible \
         builds.";
    };
  ]

let research_experiences =
  [
    {
      title = "Student Researcher";
      company = "Integrative Systems Biology Lab, Georgia Tech";
      duration = "December 2024 - Present";
      description =
        "Developed high-performance C++ reaction-diffusion models simulating \
         cell movement using Eigen and OpenMP. Reduced simulation complexity \
         from O(n²) to O(n) via sparse-matrix reformulation and coefficient \
         precomputation, achieving ~40× speed-up on Slurm HPC. Building this \
         work into undergraduate thesis to demonstrate predictive modeling \
         prior to wet-lab validation.";
    };
    {
      title = "Research Assistant";
      company = "Coskun Lab, Georgia Tech";
      duration = "December 2024 - Present";
      description =
        "Integrated computational and experimental approaches to study kidney \
         transplant rejection using high-resolution immunofluorescence and \
         biopsy imaging data. Applied image registration, unsupervised \
         clustering, and cross-validation to distinguish rejection from \
         healthy tissue. Refined imaging pipelines and validate ML-driven \
         predictions in collaboration with graduate researchers.";
    };
    {
      title = "Research Assistant";
      company = "SIPLab, Georgia Tech";
      duration = "May 2024 - Present";
      description =
        "Implemented transformer-based neural network model predictive \
         controller (NNMPC) for nonlinear dynamical systems. Rewrote \
         controller in C++ with Eigen and OpenMP, achieving 25× faster runtime \
         compared to Python implementation. Automated large-scale training and \
         simulation workflows with Snakemake and Python.";
    };
  ]

let render_experience ~page_dims graph =
  let work_el = render_experiences ~page_dims work_experiences graph in
  let research_el = render_experiences ~page_dims research_experiences graph in
  Bonsai.map2 work_el research_el ~f:(fun work_el research_el ->
      Vdom.Node.section
        ~attrs:[ Vdom.Attr.id "experience" ]
        [
          Vdom.Node.div
            ~attrs:[ Vdom.Attr.class_ "text" ]
            [
              Vdom.Node.h6 [ Vdom.Node.text "Experiences" ];
              Vdom.Node.h2 [ Vdom.Node.text "My recipe." ];
              Vdom.Node.div
                [ Vdom.Node.h6 [ Vdom.Node.text "Work experience" ]; work_el ];
              Vdom.Node.div
                [ Vdom.Node.h6 [ Vdom.Node.text "Research" ]; research_el ];
            ];
        ])

let render_projects _graph =
  Bonsai.return (Vdom.Node.section ~attrs:[ Vdom.Attr.class_ "projects" ] [])

let component graph =
  let page_dims, page_attr = measure_el graph in
  let banner = render_banner graph in
  let about = render_about graph in
  let experience = render_experience ~page_dims graph in
  let projects = render_projects graph in
  let footer = render_footer graph in
  let children =
    Bonsai.map5 banner experience about projects footer
      ~f:(fun banner experience about projects footer ->
        [ banner; about; experience; projects; footer ])
  in
  Bonsai.map2 children page_attr ~f:(fun children page_attr ->
      Vdom.Node.main ~attrs:[ page_attr; Vdom.Attr.class_ "page" ] children)
