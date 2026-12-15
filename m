Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E751606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gabEwO0y;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OCyaqjhW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y35j3teAxnmfSyA+25UEXyYCOb6l/I+JgQgjTJv6+J0=; b=gabEwO0yoSxsDv
	k+n6yreBoL+Mwb1spS2xa0RuwNYJ3C2n8Ine3ZQJbkINfGy6vPgeJJ3+AxfQ5+ZkaGLuYLm2o0fcN
	tVquAWv5Nvkv4+TzjTr/shmWLi0oRgxs+3wNnbu60FVLq5sn11/Ib8ai3e+d83fsf0aD10C0VDOxn
	48r5h4z1xldfi4LNbrgrld9vPzBXYtf7JEl+cM7OIQRRux+nHugo2WT3Ug4GPponeQ6TH0EB8fvgF
	KxLZtdD2va2zTAxiWcWzRybvCQU8tIM3XwTokml10LXxCBHx5aow1o/noyT3zSYSJ6uIrbpl4ZojF
	GOXJaUzbKyEvmi2tujVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOJI-00000009xYL-0AAY;
	Tue, 15 Dec 2026 08:55:00 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOJF-00000009xXl-2BlY;
	Tue, 15 Dec 2026 08:54:59 +0000
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UBdn1815579;
	Tue, 15 Dec 2026 08:54:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Y35j3t
	eAxnmfSyA+25UEXyYCOb6l/I+JgQgjTJv6+J0=; b=OCyaqjhW05p5WznHc59tbh
	FJVcb0pB7uwlQQafJFY4AZEuis5k8FcAGodReUgx4oKXUpsoXYW9DQMZlQZGje+a
	SFAtaAwlJ+J01/ymwvkH3bgsXHb5590HMhmFzFZ5+xIfChuW1GP2d80RLcmZj6kQ
	DAynhMtxSJ5IoMXBz9B8KqSzj2In94QgOYDo1MgaL110vnFxUtxBj9+8daLZMkUw
	gREpabugN50S7knpu3fLtdDKhaquDahuVSw58Nv0gnQY33BPVZfSxCnVMdLTlhtF
	4yexjyYVoP4qWVQnj+MxQBSk4E8aIMw7dsNLDnsQi6zWd+ksu0hAFEjLkysZ9lSg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemecmp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:54:20 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF86O3R1867331;
	Tue, 15 Dec 2026 08:54:19 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ygd53-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:54:19 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF8sI5T8061364
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:54:18 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F064F5805D;
	Tue, 15 Dec 2026 08:54:17 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8F9215805A;
	Tue, 15 Dec 2026 08:54:11 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 08:54:11 +0000 (GMT)
Message-ID: <cf578bf2-672f-4e60-93dd-a4b59343d1f4@linux.ibm.com>
Date: Tue, 15 Dec 2026 09:54:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v4 06/15] x86: unwind_user: Support Minimal DWARF CFI
 user unwinding
To: Ian Rogers <irogers@google.com>, linux-kernel@vger.kernel.org,
        linux-trace-kernel@vger.kernel.org, acme@kernel.org,
        namhyung@kernel.org, dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org,
        mingo@redhat.com, tglx@kernel.org, bp@alien8.de,
        dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
        catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
        linux-arm-kernel@lists.infradead.org, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com,
        agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com,
        linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org,
        shuah@kernel.org, linux-kselftest@vger.kernel.org,
        linux-perf-users@vger.kernel.org, wnliu@google.com
References: <20261214233628.2800829-1-irogers@google.com>
 <20261214233628.2800829-7-irogers@google.com>
Content-Language: en-US
From: Jens Remus <jremus@linux.ibm.com>
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <20261214233628.2800829-7-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX176h9VeMTq6p
 6SaX1nj2+BK6vKukqJxDLBuhedDtkRiDzmzH6LFVscn0+91rQCdQReaCWmxDW6MTvSImssFG8b/
 cTUyykJmiN/+6M5zX6OLtF/vqJ6MBJo=
X-Proofpoint-GUID: anEmqS2gLnxjViRmX1wsqG1bCnS0zeth
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b21003c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=1XWaLZrsAAAA:8 a=MqONNTMzmT78Hj8QwZMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ho2K4tVbQemR2IcWsKBSbUPTNFEeHSDI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX9KuJ2xog/++l
 1DehBwiktgnPsJk8zhjY7767A9EldOnvaTaEEA849wLFSmmR3WBV8Ve6fkD436obKxySYqTqJTt
 i+lZlV+rDRXeGiX8wSKVkZN8xLsxifnzOQcaTbfasErgEQvERiCWhRlRIgPP3opaISPa76l4ADf
 u/0/ADWsa9J2ZPrf2x0SueQ6BstRQFE9+OE4zgfaMZqhSvoiI+kvd6tJXKCI2bwZBHx16zTSp/d
 AikBBmTwDqVbtX4eOQOlwncjaiptgDR6+YTiEkdw/Bjxeai7UwBmODRVQz7hr7jdU9rdQk5GW8x
 1ewGvrVyOOXMChJmscqFQbl7H2ULUjg2C3uqbKErG7QVwD1jRRFuna2ubkl53amEnPF/C8X9DZT
 iNAD9f3WkxO2/2ySSHjay1fB59inNvDq7K6+HOn4GF5GSPCwKKhOSy4csboOKQPE/V2FN5lvUAh
 5lpV69z/wnXuK7ZFucg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_005457_574905_4435005B 
X-CRM114-Status: GOOD (  13.28  )
X-Spam-Score: -2.6 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ian,

just as small nit found running b4 shazam to apply your series.

On 12/15/2026 12:36 AM, Ian Rogers wrote:
> Provide unwind_user_cfi_arch() in arch/x86/include/asm/unwind_user.h for
> both 64-bit x86-64 (%rsp=7, %rbp=6, %rip=16) and 32-bit IA-32 compat
> (%esp=4, %ebp=5, %eip=8) user tasks, select HAVE_UNWIND_USER_CFI on
> X86_64, and implement unwind_user_cfi_plt_frame() in
> arch/x86/kernel/stacktrace.c to recognize canonical 64-bit and 32-bit
> .plt0, lazy .plt, CET/IBT .plt and .plt.sec, and .plt.got stubs lacking
> linker-synthesized .eh_frame FDEs (e.g. ld.lld).
> 
> Signed-off-by: Ian Rogers <irogers@google.com>

> diff --git a/arch/x86/kernel/stacktrace.c b/arch/x86/kernel/stacktrace.c

> +int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
> +			      unsigned long vma_start, unsigned long vma_end,
> +			      struct unwind_user_frame *out_frame)
> +{
...

> +	return 0;
> +}
> +#endif /* CONFIG_UNWIND_USER && CONFIG_HAVE_UNWIND_USER_CFI */
> +

Nit: Move the tailing empty line before the #endif.

Regards,
Jens
-- 
Jens Remus
Linux on Z Development (D3303)
jremus@de.ibm.com / jremus@linux.ibm.com

IBM Deutschland Research & Development GmbH; Vorsitzender des Aufsichtsrats: Wolfgang Wendt; Geschäftsführung: David Faller; Sitz der Gesellschaft: Ehningen; Registergericht: Amtsgericht Stuttgart, HRB 243294
IBM Data Privacy Statement: https://www.ibm.com/privacy/


