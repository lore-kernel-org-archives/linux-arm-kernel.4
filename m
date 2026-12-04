Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E341E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g0Lrbr/k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Ki/v/V1a;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rKXRU+Dx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jwNnRlHyfykAxJ7HvAiCfSOrqRySSbfEy1AndddsSdc=; b=g0Lrbr/k8JXPArb6LR796SF2Ee
	L2VgOLYCpsa4U7JCVPEjGj3Si9YKqBeuq6+TdWL5HJnm1eWCBfQKC5FFkiAYCiewxtdV6aoxig64p
	fVX2gQnCcZW3uQGRfW2W9lrcNLcR/c2AdNuaJYARHWLmP5uri/b/hv/KrhUoVi8OOM6cwN/TEz8vj
	cD0UwZPSvLV/fLoipvHqIA38+eABcSFfCs471GYSf1tY7sFSyP0W1RmBwijdkFlQTCe/Cd25W1TBj
	t94l+EWQaKPFmWCBrqXwawdXqT8rfmwS4eqAczwzdUsOewP1SnES0sj8IeIf1q11lZsdWYAUGkxhB
	yX40zaaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZS4z-00000000ERN-1Nfl;
	Fri, 04 Dec 2026 12:07:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZS4p-00000000EQ4-0ljv
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 12:07:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=jwNnRlHyfykAxJ7HvAiCfSOrqRySSbfEy1AndddsSdc=; b=Ki/v/V1adkW9j6XhkLJpfC8/7e
	jW3b6HUHnzZAo/l4C9EZWjNi6hOD2tuXy+2IMFxZ2Dik3FI7FCuYQ/+nmYpzX8HLgPf8FsFPpNMyZ
	ed4AN5P4OdyWAqWTRmXKb24zX7jIG4K7+rxTs+C6eIAKraOvDQd5vYIyjnkp2yi+gqgtUHVDT1y7v
	xXkW1E9O+lnQMEPr0Yhygi/AV2xucdMBp6heZb4rnlC1e0pSAoqYaQjdjRqt5uaRBsVEAoL4z5TxL
	80o7fm+Phlia40SW+5rbrO1VC/NR4focID3T2aKCvoMKXbLL9FEjDtIP6Ie3j5zyKMisR0+Y+Fixl
	/wDwloTw==;
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZS4k-0000000EMlA-2Jmd
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:07:45 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYWw52008321;
	Fri, 4 Dec 2026 12:07:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=jwNnRlHyfykAxJ7HvAiCfSOrqRySSb
	fEy1AndddsSdc=; b=rKXRU+DxIRg4+Ygmlbch3ibpmAL2k7CrDiWrpsvTeeJwSc
	h4gW92djAHVWzx04SYOYa66OFDtQFm+6X+g4iUCr9J0KTQ3LWdMRuIH/ATX1svqZ
	HYfPFD8qiZ7vMFFK5o8lyPDx8UbISZwzolqnJT74isWh3jeKC1dpU62K/ASFG1QG
	ZVP3PeLQ5S7RfzOQXQNY4vJKJWQEb6D8QXfBB+TNnLSNLlKwGx/obyybCpW0QaTu
	GFJgCz+Y6GkpmWMmngavIV7bhfF22k9B5t4JPctWUlpewaz+93CNjzIJZ6Cjpc/s
	oFKh1Ch6VjKHap7q5+3pO8MLJtkrmCc3akIVI9jw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgesf6h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:07:18 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJKRo3120316;
	Fri, 4 Dec 2026 12:07:17 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jbngghpp6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:07:17 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4C7DdK30933406
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:07:13 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4994520043;
	Fri,  4 Dec 2026 12:07:13 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4D9AD20040;
	Fri,  4 Dec 2026 12:07:12 +0000 (GMT)
Received: from osiris (unknown [9.111.44.9])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 12:07:12 +0000 (GMT)
Date: Fri, 4 Dec 2026 13:07:11 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Friedrich Welter <fritz@linux.ibm.com>,
        Gautam Gala <ggala@linux.ibm.com>,
        Hariharan Mari <hari55@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Nico Boehr <nrb@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, Paolo Bonzini <pbonzini@redhat.com>,
        linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH v4 13/25] s390: Read/write ARM system registers
Message-ID: <20261204120711.18582D59-hca@linux.ibm.com>
References: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
 <20261127-sysreg-v4-13-a6318d18aab5@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-sysreg-v4-13-a6318d18aab5@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX3fdbkIDKhIC0
 ZjI9ReEpoB7FdOhDacr4nXqASFEvh/BYwxCM2lG5056v3DHjHjJEvLqfBF0DG4fuiLvfmKJl4Le
 vvdu1OikTr7mm6bfG676TO3eHwTvawNybp/EWOzrzmqR6GXqjDB5qYgTdnjHZ95kBftyUjw9s0w
 TzUhA/LRwN82JCu9EotxgPTNQLfVRV6QV+Jf47GlINRUvnPE0GeRp5x+v+Kk2NyCgt9ADrFadHN
 dV205Vxv0DFQquiDGnE1RCv9PGks3jx3IzyXHE9H3//kNwQYtQGbI7oc1san0nNOBtLpfKgM7GD
 meRBfRsQi5ceCK8D1vRB6uwgAE1WSveqjEhTxCQt67znNP+8w7m1sDbFYPiLI69VmKz51f44NIh
 48Wx6e+Ki5H0mKbLAcl26BvmJ0alVoLm9CZXddhrS1Qh3HeRXhaTzP3kHMCh9Da0RnfussAARu3
 wzfG5yAhX9IJd2v/D0w==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12acf6 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=L5Y8oHSjLtEFKCG2u0wA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: dtQIteZmcezLihesLEoNmgSeLGipOXOD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX2hcZdVdfu9Dr
 BiSCDKkUGxWnehh1mJWWD3OQb8dtLhcVQPElO7ZoIxr2K+Hhvo3KHNcOYG+5bmmomiIy7USjrrL
 /LXrGihLhbzd61Xtt38CZFjgmphtJ0U=
X-Proofpoint-ORIG-GUID: dtQIteZmcezLihesLEoNmgSeLGipOXOD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1011 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040048
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_120742_781914_78388B65 
X-CRM114-Status: GOOD (  15.53  )
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 03:22:16PM +0100, Steffen Eiden wrote:
> Introduce Extract Arm System Register and Set Arm System Register to
> enable s390 hosts to read and write system registers for arm64 guests.
> The new instructions use the new RIE_H instruction format. Add assembler
> macros to create instructions in RIE_H format manually. Add Support for
> disassembling the new instructions.
> 
> Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> ---
>  arch/s390/include/asm/sae-asm.h | 45 +++++++++++++++++++++++++++
>  arch/s390/include/asm/sae.h     | 67 +++++++++++++++++++++++++++++++++++++++++
>  arch/s390/kernel/dis.c          |  1 +
>  arch/s390/tools/opcodes.txt     |  2 ++
>  4 files changed, 115 insertions(+)

Acked-by: Heiko Carstens <hca@linux.ibm.com>

