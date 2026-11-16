import { Button } from '@/components/ui/button';
import { cn } from '@/lib/utils';

export const HeroContent = ({ mobile = false }: { mobile?: boolean }) => {
  const textSize = mobile ? 'w-full' : 'w-1/2';
  const nameSize = mobile ? 'text-8xl leading-[1.3]' : 'text-9xl leading-[1.2]';

  return (
    <div className="flex flex-col gap-8">
      <div className="flex flex-col overflow-hidden">
        <h2>Hi, I&apos;m</h2>
        <h1
          className={cn(
            'font-bold bg-linear-to-r from-tblue to-tgreen text-transparent bg-clip-text transition-all',
            nameSize
          )}
        >
          Aaron Hung
        </h1>
      </div>
      <p className={textSize}>
        I&apos;m a third year <b>computer science + biochemistry</b> student at{' '}
        <b>Georgia Tech 🐝</b>. My passions are in software and biotechnology,
        and I strive to leverage the power of modern computing to improve life
        everywhere, for everyone.
      </p>
      <p className={textSize}>
        I have a strong passion for software engineering and its potential to
        drive innovation across fields. In software, my main interests are split
        between high performance computing, which involves writing optimized
        code for performance-critical programs, and machine learning, pushing
        forward the cutting edge of AI by advancing our understanding of the
        math that underlies the programmers of tomorrow.
      </p>
      <p className={textSize}>
        At the same time, I’ve found that my interests extend beyond traditional
        software development into the life sciences, where computation and
        biology intersect in powerful ways. You can explore some of my key
        projects, publications, and ongoing work below.
      </p>
      <div className={cn('flex flex-col items-center', textSize)}>
        <Button className="w-32">
          <a target="_blank" rel="noreferrer" href="/resume.pdf">
            Resume
          </a>
        </Button>
      </div>
      <div className="w-1 h-8"></div>
    </div>
  );
};
