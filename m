Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E54606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qkZn5jKT;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pwYIt0gm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ur2udp34W0gS+StkFrSRtkWJHB+0wvcTbaeQ7dQtAwE=; b=qkZn5jKTf9L/Sgry94Nkfd2USE
	zdP0VTEtfInZ5UW6doByWxFn6+7jdsJGp6ZfnusDlxbsSyX5hp8LcTB83A9Py0BJDq088ekwVK+X6
	K8fUcpahdyZ6+e7MbrReZhOOFe4g6euaUdb0ki2QeqpHqWmiC9xZbfE5Xp+USu4N27/ko/CeibELU
	haZtduafnBZKH1n/4MfsMiV1BS8AU7Fn1BmNyJczv3aS6vR8DcsEc+G4KGusCvz26gk8mIDsvhqFL
	cY+RRIH9LA+bhhr0iZpWaFwMBw1w3Ef1ERD5mqd2oiyPSa8I1DbNX0Fj5AGvD38YnuZTr2cKeyvND
	7PJn1Iqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZS0l-00000000E27-2CKT;
	Fri, 04 Dec 2026 12:03:35 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZS0g-00000000E01-1eO4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:03:34 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYdQT1973790;
	Fri, 4 Dec 2026 12:02:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=ur2udp34W0gS+StkFrSRtkWJHB+0wv
	cTbaeQ7dQtAwE=; b=pwYIt0gmj5T7pzrz/eUZ/QClIyhfxC+5nI3j20kznFNxAx
	ptUUATJTiOtS+cC0VzdFQWcs2vc15Cv6x6eBEfxWIcmbtdlqqu7/h+15Z6/vMbvS
	IdSapo6XLPs9av9LuhSyW94O4PPuwqol1xVqeNZaQ0BAoy8p/1Fz7CYGS221HJtF
	tQVBS84TIYFQZPGla1AvdV8f7xZIy/4ZLYKwYCKsZSQRwTbq7IuuUE9NoBQHlHD8
	ithopPrq7tb7jQyKpVrr9pymfU5JDm8WL27fry12pyW8Prtsge+/5kE0cTSVppHu
	vvq/USZUKgAMsGHmk7ESi2J+STz6cFTmXncc5xgQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghhbvt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:02:57 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJYkl890512;
	Fri, 4 Dec 2026 12:02:57 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9t54f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:02:56 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4C2rOx49349040
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:02:53 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1671B20049;
	Fri,  4 Dec 2026 12:02:53 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0F49520040;
	Fri,  4 Dec 2026 12:02:52 +0000 (GMT)
Received: from osiris (unknown [9.111.44.9])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 12:02:51 +0000 (GMT)
Date: Fri, 4 Dec 2026 13:02:50 +0100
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
        linux-s390@vger.kernel.org, Jens Remus <jremus@linux.ibm.com>
Subject: Re: [PATCH v4 12/25] s390: Add range check asm macro
Message-ID: <20261204120250.18582Cce-hca@linux.ibm.com>
References: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
 <20261127-sysreg-v4-12-a6318d18aab5@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-sysreg-v4-12-a6318d18aab5@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: -piWTjKv6ycwdwGrjthmNaiHPCSvVOPP
X-Proofpoint-GUID: -piWTjKv6ycwdwGrjthmNaiHPCSvVOPP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX0bAbTXEd9W2S
 wENWgmeNiF92HE12qef/f4DLlnL/PmZF9DgJj2uVuWoQVC+PFkBZAhD1DsXV7qcEj91X+kGvEpN
 AXbnkQUlGUjz7dbyF5D4l7okg46N9ZpBt3vkZdCKNildE4HnYCvqkDaEJJ7p3qslbVs2VBZJ8yf
 v1735CZ7CuYO7Y0lAgYWoynwEDCSKzD33e7Zv0iuc2bW3SqqSDXWZrJtlp83KsOfOnbFsMT45Bm
 BJsPZHW4h2W7F7TSUkbRmUZ1n4pZ9yD1Pfo08ekBVxYnH2hzCZinFt2y75j4acKol2mByNS7Eri
 M/VkaZZ5Ef0l5DasHExQOl+gnA5p2xjB1/MXh2jOIxbEFv/vPngYVd+LmAAvDM6f2pch+CLOTxn
 8YOM1/o+0YkSQcCOT+nenet4lhcpIAtJ31dPjJHLOKqjQhEZTwVsIaWkzRHI9mzkdezcdSDUgr/
 zW6i+xnaz1OWb/PI7Dw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX0Pe3ZKKcMkJj
 th64/IGTNlhve/BV8Kbkmyu/Fkhj9lxh3rqgv4eA2CcFcfOeki6oTp5jT1Ho51U7cAmPE9h39gj
 ty5GHPnWn3eetwKbEkGX8tLmdFmXI54=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b12abf1 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=22wFmkZdi2BJZRVSLp8A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1011 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_040332_525617_37E2323B 
X-CRM114-Status: GOOD (  17.40  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 03:22:15PM +0100, Steffen Eiden wrote:
> From: Jens Remus <jremus@linux.ibm.com>
> 
> The range check macro turns cryptic assembler errors into an easy to
> understand error if e.g. someone mistypes an input value in an asm
> macro.
> 
> Add an asm macro that verifies that a given input value is in a specific
> range. Add macros which check for ranges often used when creating
> instructions. While at it, add a range check for the register numbers in
> the GR_NUM and VX_NUM macro.
> 
> Signed-off-by: Jens Remus <jremus@linux.ibm.com>
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> ---
>  arch/s390/include/asm/insn-common-asm.h | 28 ++++++++++++++++++++++++++++
>  1 file changed, 28 insertions(+)

Acked-by: Heiko Carstens <hca@linux.ibm.com>

