# Reference manuals

The PDFs in this directory are the manuals this fork cites for encodings,
operand ranges, relocations and per-core features. A citation uses the short
name in the table plus a section, table or page, for example
`VLEPEM Table B-3`.

<table>
  <thead>
    <tr>
      <th>Group</th>
      <th>Short name</th>
      <th>Document</th>
      <th>What it covers</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td rowspan="2">VLE</td>
      <td>VLEPEM</td>
      <td>
        <ul>
          <li><a href="VLEPEM.pdf"><code>VLEPEM.pdf</code></a></li>
        </ul>
      </td>
      <td>Variable-Length Encoding (VLE) Programming Environments Manual, Rev. 0 (07/2007), a supplement to the EREF. Instruction pages (chapter 3), formats (Appendix A) and opcode tables (Appendix B).</td>
    </tr>
    <tr>
      <td>VLEPIM</td>
      <td>
        <ul>
          <li><a href="VLEPIM.pdf"><code>VLEPIM.pdf</code></a></li>
        </ul>
      </td>
      <td>Variable-Length Encoding (VLE) Extension Programming Interface Manual, Rev. 1 (2/2006). ELF <code>apuinfo</code>, the VLE section and program flags, VLE relocations and simplified mnemonics.</td>
    </tr>
    <tr>
      <td rowspan="3">SPE and embedded floating point</td>
      <td>SPEPEM</td>
      <td>
        <ul>
          <li><a href="SPEPEM.pdf"><code>SPEPEM.pdf</code></a></li>
        </ul>
      </td>
      <td>Signal Processing Engine (SPE) Programming Environments Manual, Rev. 0 (01/2008), a supplement to the EREF. SPE and embedded floating-point instructions and encodings.</td>
    </tr>
    <tr>
      <td>SPE2PIM</td>
      <td>
        <ul>
          <li><a href="228988733-Freescale-Signal-Processing-Extension-2-ISA-Reference-Manual.pdf"><code>228988733-Freescale-Signal-Processing-Extension-2-ISA-Reference-Manual.pdf</code></a></li>
        </ul>
      </td>
      <td>Enhanced Signal Processing Extension and Embedded Floating-Point Version 2 Auxiliary Processing Units Programming Interface Manual, Rev. 1.0-2 (08/2013). C types, operators and the <code>__ev_*</code> intrinsics for SPE 1.1, SPE2 and EFP2, with the assembler form each intrinsic maps to. No opcodes.</td>
    </tr>
    <tr>
      <td>EB689</td>
      <td>
        <ul>
          <li><a href="EB689.pdf"><code>EB689.pdf</code></a></li>
        </ul>
      </td>
      <td>Engineering Bulletin EB689, Rev. 0 (2/2008), <em>Additional SPE Instructions for Devices that Support VLE</em>. Encodings of the <code>efsmadd</code> / <code>evfsmadd</code> family on e200z3 and e200z6 parts that implement VLE.</td>
    </tr>
    <tr>
      <td rowspan="7">e200 core reference manuals</td>
      <td>Z0RM</td>
      <td>
        <ul>
          <li><a href="E200Z0.pdf"><code>E200Z0.pdf</code></a></li>
        </ul>
      </td>
      <td>e200z0 Power Architecture Core Reference Manual (<code>e200z0CORERM</code>), Rev. 0 (4/2008). The VLE-only e200z0 and e200z0h cores.</td>
    </tr>
    <tr>
      <td>Z1RM</td>
      <td>
        <ul>
          <li><a href="e200z1RM.pdf"><code>e200z1RM.pdf</code></a></li>
        </ul>
      </td>
      <td>e200z1 Power Architecture Core Reference Manual, Rev. 0 (09/2008). Instruction set and pipeline.</td>
    </tr>
    <tr>
      <td>Z3RM</td>
      <td>
        <ul>
          <li><a href="um0434-e200z3-powerpc-core-reference-manual-stmicroelectronics.pdf"><code>um0434-e200z3-powerpc-core-reference-manual-stmicroelectronics.pdf</code></a></li>
        </ul>
      </td>
      <td>ST UM0434, e200z3 PowerPC core reference manual, Rev. 2. Instruction set and pipeline.</td>
    </tr>
    <tr>
      <td>Z4RM</td>
      <td>
        <ul>
          <li><a href="e200z4RM-0.pdf"><code>e200z4RM-0.pdf</code></a></li>
        </ul>
      </td>
      <td>e200z4 Power Architecture Core Reference Manual (<code>e200z4RM</code>), Rev. 0 (10/2009). Supports e200z446n3, including SPE 1.1 and EFPU2.</td>
    </tr>
    <tr>
      <td>Z6RM</td>
      <td>
        <ul>
          <li><a href="e200z6RM-0.pdf"><code>e200z6RM-0.pdf</code></a></li>
        </ul>
      </td>
      <td>e200z6 PowerPC Core Reference Manual, Rev. 0 (6/2004). This revision does not describe VLE.</td>
    </tr>
    <tr>
      <td>Z759CRM</td>
      <td>
        <ul>
          <li><a href="e200z759CRM-2.pdf"><code>e200z759CRM-2.pdf</code></a></li>
        </ul>
      </td>
      <td>e200z759n3 Core Reference Manual, document number e200z759n3CRM, Rev. 2 (January 2015), stored as e200z759CRM-2.pdf. SPE 1.1 and EFPU2.</td>
    </tr>
    <tr>
      <td>Z7RM</td>
      <td>
        <ul>
          <li><a href="e200z760RM.pdf"><code>e200z760RM.pdf</code></a></li>
        </ul>
      </td>
      <td>e200z760n3 Power Architecture Core Reference Manual (<code>e200z760RM</code>), Rev. 2 (06/2012). SPE 2.1 and EFPU2. The cover titles it as the e200z7 core reference manual and names e200z760n3 as the core it supports.</td>
    </tr>
    <tr>
      <td rowspan="5">Devices and application notes</td>
      <td>AN4175</td>
      <td>
        <ul>
          <li><a href="AN4175.pdf"><code>AN4175.pdf</code></a></li>
        </ul>
      </td>
      <td>MPC5674F to MPC5676R Migration Guide, Rev. 1 (12/2012). Section 4: e200z760 has SPE2 and e200z759 has SPE 1.1.</td>
    </tr>
    <tr>
      <td>AN4802</td>
      <td>
        <ul>
          <li><a href="AN4802.pdf"><code>AN4802.pdf</code></a></li>
        </ul>
      </td>
      <td>Qorivva MPC57xx e200zx Core Differences, Rev. 0 (10/2013). Table 3 lists SPE 1.1, SPE2, LSP and floating-point options for each core.</td>
    </tr>
    <tr>
      <td>MPC5744PRM</td>
      <td>
        <ul>
          <li><a href="MPC5744PRM-6.1.pdf"><code>MPC5744PRM-6.1.pdf</code></a></li>
          <li><a href="MPC5744PRM-6.1-2021-09-12.pdf"><code>MPC5744PRM-6.1-2021-09-12.pdf</code></a></li>
        </ul>
      </td>
      <td>MPC5744P Reference Manual set, document number MPC5744PRM, Rev. 6.1 (10/2017): reference manual Rev. 6 and Addendum Rev. 2. e200z4251n3 and e200z424, the core MPU, and <code>mpure</code> / <code>mpuwe</code> / <code>mpusync</code>. The two files have the same page text. <code>MPC5744PRM-6.1.pdf</code> is the 13 June 2018 save. <code>MPC5744PRM-6.1-2021-09-12.pdf</code> is the 12 September 2021 save.</td>
    </tr>
    <tr>
      <td>MPC5674F DS</td>
      <td>
        <ul>
          <li><a href="MPC5674F_DS.pdf"><code>MPC5674F_DS.pdf</code></a></li>
        </ul>
      </td>
      <td>MPC5674F Microcontroller Data Sheet. The features page records SPE2 on the e200z760 core.</td>
    </tr>
    <tr>
      <td>S32R274RM</td>
      <td>
        <ul>
          <li><a href="S32R274-Series-Reference-Manual-4.pdf"><code>S32R274-Series-Reference-Manual-4.pdf</code></a></li>
        </ul>
      </td>
      <td>S32R274 Series Reference Manual, document number S32R274, Rev. 4 (05/2018). Section 16.1 is the e200z7260n3 core overview. The copy in this directory is a truncated linearized PDF (its dictionary declares 24,386,406 bytes) and does not open.</td>
    </tr>
    <tr>
      <td rowspan="3">Application binary interfaces</td>
      <td>PPCEABI</td>
      <td>
        <ul>
          <li><a href="PPCEABI.pdf"><code>PPCEABI.pdf</code></a></li>
        </ul>
      </td>
      <td>PowerPC Embedded Application Binary Interface, 32-bit implementation, Version 1.0 (1995). <code>R_PPC_EMB_*</code> relocations and the small-data sections and registers.</td>
    </tr>
    <tr>
      <td>E500ABI</td>
      <td>
        <ul>
          <li><a href="E500ABIUG.pdf"><code>E500ABIUG.pdf</code></a></li>
        </ul>
      </td>
      <td>PowerPC e500 Application Binary Interface User's Guide (<code>E500ABIUG</code>), Rev. 1.0 (3/2003). Calling sequence, SPE register usage, stack frame and the base <code>apuinfo</code> format.</td>
    </tr>
    <tr>
      <td>PA32EABI</td>
      <td>
        <ul>
          <li><a href="Power-Arch-32-bit-ABI-supp-1.0-Embedded.pdf"><code>Power-Arch-32-bit-ABI-supp-1.0-Embedded.pdf</code></a></li>
        </ul>
      </td>
      <td>Power Architecture 32-bit Application Binary Interface Supplement 1.0, Embedded, published 19 April 2011. Small data areas and the relocation table, including <code>R_PPC_VLE_ADDR20</code> and the embedded SPE relocations.</td>
    </tr>
    <tr>
      <td rowspan="7">PowerPC and Book E architecture</td>
      <td>EREF</td>
      <td>
        <ul>
          <li><a href="EREFRM.pdf"><code>EREFRM.pdf</code></a></li>
        </ul>
      </td>
      <td>EREF 2.0: A Programmer's Reference Manual for Freescale Power Architecture Processors (<code>EREF_RM</code>), Rev. 0 (09/2011). Supports the e200 and e500 families. Book E and EIS instruction definitions shared with VLE.</td>
    </tr>
    <tr>
      <td>BookE</td>
      <td>
        <ul>
          <li><a href="BOOK_EUM.pdf"><code>BOOK_EUM.pdf</code></a></li>
          <li><a href="IBM_Enhanced_PowerPC_Architecture_Book_E_Ver_1.0_200205.pdf"><code>IBM_Enhanced_PowerPC_Architecture_Book_E_Ver_1.0_200205.pdf</code></a></li>
        </ul>
      </td>
      <td>Book E: Enhanced PowerPC Architecture, Version 1.0 (7 May 2002). The two files are separate PDF renditions of that edition.</td>
    </tr>
    <tr>
      <td>PEM</td>
      <td>
        <ul>
          <li><a href="IBM_PowerPC_Microprocessor_Family_Programming_Environments_Manual_for_64_and_32-Bit_Microprocessors_Ver_2.0_200306.pdf"><code>IBM_PowerPC_Microprocessor_Family_Programming_Environments_Manual_for_64_and_32-Bit_Microprocessors_Ver_2.0_200306.pdf</code></a></li>
        </ul>
      </td>
      <td>PowerPC Microprocessor Family: Programming Environments Manual for 64 and 32-Bit Microprocessors, Version 2.0 (10 June 2003).</td>
    </tr>
    <tr>
      <td>Book I</td>
      <td>
        <ul>
          <li><a href="IBM_PowerPC_User_Instruction_Set_Architecture_Book_I_Ver_2.01_200309.pdf"><code>IBM_PowerPC_User_Instruction_Set_Architecture_Book_I_Ver_2.01_200309.pdf</code></a></li>
        </ul>
      </td>
      <td>PowerPC User Instruction Set Architecture, Book I, Version 2.01 (September 2003). Classic UISA.</td>
    </tr>
    <tr>
      <td>Book II</td>
      <td>
        <ul>
          <li><a href="IBM_PowerPC_Virtual_Environment_Architecture_Book_II_Ver_2.01_200312.pdf"><code>IBM_PowerPC_Virtual_Environment_Architecture_Book_II_Ver_2.01_200312.pdf</code></a></li>
        </ul>
      </td>
      <td>PowerPC Virtual Environment Architecture, Book II, Version 2.01 (December 2003). Classic VEA.</td>
    </tr>
    <tr>
      <td>Book III</td>
      <td>
        <ul>
          <li><a href="IBM_PowerPC_Operating_Environment_Architecture_Book_III_Ver_2.01_200312.pdf"><code>IBM_PowerPC_Operating_Environment_Architecture_Book_III_Ver_2.01_200312.pdf</code></a></li>
        </ul>
      </td>
      <td>PowerPC Operating Environment Architecture, Book III, Version 2.01 (December 2003). Classic OEA.</td>
    </tr>
    <tr>
      <td>ISA207</td>
      <td>
        <ul>
          <li><a href="PowerISA_V2.07B.pdf"><code>PowerISA_V2.07B.pdf</code></a></li>
        </ul>
      </td>
      <td>Power ISA Version 2.07 B (30 January 2018). Book VLE, the last Power ISA to include it, as a cross-check of VLEPEM, plus the SPE and embedded floating-point categories.</td>
    </tr>
  </tbody>
</table>
