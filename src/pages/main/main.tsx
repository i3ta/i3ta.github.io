import { useEffect, useRef, useState } from 'react';
import { useScrollAbsolute } from '@/hooks/useScrollAbsolute';
import { useScale } from '@/hooks/useScale';
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs';
import { HeroContent } from '@/components/heroContent';
import { Button } from '@/components/ui/button';
import {
  IconBrandLinkedin,
  IconBrandGithub,
  IconMail,
} from '@tabler/icons-react';
import { Experience } from '@/components/experience';
import { Projects } from '@/components/projects';
import { Publications } from '@/components/publications';
import { Footer } from '@/components/footer';
import { useWindowSize } from '@/hooks/useWindowSize';
import { About } from '@/components/about';
import { cn } from '@/lib/utils';
import { DnaBackground } from '@/components/dnaBackground';

export const Main = () => {
  const { width } = useWindowSize();
  const mobileView = width < 920;

  return (
    <>
      {/* Page */}
      <div className="relative w-screen flex flex-row justify-center pt-16 overflow-hidden">
        {/* Background layers */}
        <div className="fixed top-0 h-screen w-screen bg-gradient-to-br from-neutral-900 to-neutral-950 -z-20" />
        <div className="h-screen -z-10 overflow-hidden border border-black shadow-black !shadow-lg">
          <DnaBackground />
        </div>
        <div className="absolute top-8 right-8 flex flex-row gap-4">
          <Button variant="ghost" size="icon" className="cursor-pointer">
            <a
              target="_blank"
              rel="noreferrer"
              href="https://www.linkedin.com/in/chia-chien-hung-78456a285"
            >
              <IconBrandLinkedin className="!w-6 !h-6" />
            </a>
          </Button>
          <Button variant="ghost" size="icon" className="cursor-pointer">
            <a target="_blank" rel="noreferrer" href="https://github.com/i3ta">
              <IconBrandGithub className="!w-6 !h-6" />
            </a>
          </Button>
          <Button variant="ghost" size="icon" className="cursor-pointer">
            <a href="mailto:ahx5x16@gmail.com">
              <IconMail className="!w-6 !h-6" />
            </a>
          </Button>
        </div>

        {/* Content */}
        <div className="relative w-9/10 max-w-5xl flex flex-col items-start gap-8">
          <div className="relative mt-36">
            <HeroContent mobile={mobileView} />
          </div>
          <div className="relative w-full flex flex-col items-center">
            <Tabs
              defaultValue="about"
              className={cn('max-w-5xl', mobileView ? 'w-full' : 'w-10/12')}
            >
              <TabsList className="w-full sticky top-8 z-20">
                <TabsTrigger value="about">About Me</TabsTrigger>
                <TabsTrigger value="experience">Experience</TabsTrigger>
                <TabsTrigger value="projects">Projects</TabsTrigger>
                <TabsTrigger value="publications">Publications</TabsTrigger>
              </TabsList>
              <TabsContent value="about">
                <About />
              </TabsContent>
              <TabsContent value="experience">
                <Experience />
              </TabsContent>
              <TabsContent value="projects">
                <Projects />
              </TabsContent>
              <TabsContent value="publications">
                <Publications />
              </TabsContent>
            </Tabs>
          </div>
        </div>
      </div>

      <Footer />
    </>
  );
};
