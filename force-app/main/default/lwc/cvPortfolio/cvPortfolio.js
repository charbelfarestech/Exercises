import { LightningElement, track } from 'lwc';

export default class CvPortfolio extends LightningElement {
    @track cvData = {
        summary: 'Result-driven fresh graduate with experience building scalable solutions . Passionate about consultiong product and intersection of business and tech  ',
        
        skills: [
            { category: 'Languages', items: 'Apex, JavaScript , HTML5, CSS, SQL , python ' },
            { category: 'Microsoft Suite', items: 'Word, Powerpoint Excel ' },
            { category: 'Tools & DevOps', items: 'Git, VS Code, Salesforce CLI, GitHub Actions, Jira' }
        ],
        
        experience: [
            {
                role: 'Salesforce Developer',
                company: 'EI Technologies',
                duration: 'June 2026 - Present',
                bullets: [
                    'Designed and developed high-performance LWC components reducing page load times by 30%.',
                    'Optimized legacy Apex triggers to enforce bulkification standards and handle high-volume data transactions.'
                ]
            },
            {
                role: 'Junior Salesforce Administrator',
                company: 'Cloud Consultants',
                duration: 'June 2025 - September 2025',
                bullets: [
                    'Configured advanced Flows, validation rules, and permission sets to streamline internal business processes.',
                    'Assisted in data migration activities using Data Loader and DemandTools.'
                ]
            },
            {
                role: 'Data Engineer Intern',
                company: 'InMind.AI.',
                duration: 'June 2024 - August 2024 ',
                bullets: [
                    'Designed and developed an ETL pipeline to manage and clean and transform data efficiently ',
                    'Built a machine learning model to detect fraudulant payments across the US with a dashboard built withn Palantir Foundry '
                ]
            }
        ],
        
        education: [
            { degree: 'B.S. in Computer Science', school: 'USEK', year: '2022-2025' },
            { degree: 'Lebanese AScientific Baccalaureate', school: 'Champville', year: '2007-2022' }
        ],
        
        certifications: [
            'Salesforce Certified Security Practicioner ',
            'Salesforce Certified Administrator'
        ],
        
        languages: ['English (Fluent)', 'French (Fluent)', 'Arabic (Fluent) ']
    };
}