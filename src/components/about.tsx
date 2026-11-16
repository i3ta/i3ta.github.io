export const About = () => {
  return (
    <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 py-8">
      <h1 className="gradient-heading col-span-2 text-center">About</h1>
      <div className="content col-span-2 flex flex-col gap-4 p-4">
        <p>
          In addition to my academic studies, I have a strong passion for
          software engineering and its potential to drive innovation across
          fields. I’ve worked on projects ranging from full-stack web
          applications to systems-level tools, gaining hands-on experience with
          modern frameworks such as React, Spring Boot, and Docker. I enjoy
          tackling challenging problems through code, whether it’s optimizing
          performance, building intuitive user experiences, or designing
          reliable backend systems. Just as importantly, I value
          collaboration—many of my most rewarding projects have come from
          working alongside others to bring an idea to life.
        </p>
        <p>
          At the same time, I’ve found that my interests extend beyond
          traditional software development into the life sciences, where
          computation and biology intersect in powerful ways. While many in
          computational biology begin with a strong foundation in biology and
          later pick up programming, I’ve approached the field from the opposite
          direction—starting with a deep understanding of computing. I believe
          that to truly harness the power of algorithms, machine learning, and
          data modeling in medicine, it’s essential to be fluent in both
          disciplines. This dual perspective has shaped my approach to research
          and development in biotechnology. From leading projects in neural
          control algorithms to contributing to molecular engineering
          initiatives, my work aims to bridge the gap between computation and
          life sciences. You can explore some of my key projects, publications,
          and ongoing work below.
        </p>
      </div>
      <img
        src="IMG_0729.jpg"
        alt="Picture of Aaron standing in flowers"
        className="rounded-xl shadow-black !shadow-lg"
      />
    </div>
  );
};
