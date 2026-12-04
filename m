Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361C9606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sAm4Dy0U;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hTXgdTpU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=72OcevrIsAo6CKQZh+f+OaR+4rHgbl0bGFZvQL1I2Wo=; b=sAm4Dy0UHkKpspM1V+FcCLQGl2
	uChGwy8g6+JC/1S8oorgUluR72hcUpiESOJK8nXNc+/0KvZkhqJK+VUN8L/GIkgRYGotyOoirv/WT
	Q7XWvgJC/DUxX3PK85M1zUqk+L24ATe9WbWSgB45LH6uF2wukwGdzsoU1IXeid0c3MPHr+wu9u79B
	hS425geRAYfMadbCTbvZvRTkskVEPtSYYZMkKD1XLcoD83r6fKXjUxdMoCZV111I0HWWrEVwhBHFa
	WCQHAEz18XK6ZVpl0pSVZoIeECGjyoS3+bEUIyOkHDffDpYNfoYxOocTpM7xgIHh5mX/9iBtiMd5R
	ZDXd47aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZS0A-00000000Dni-2uwD;
	Fri, 04 Dec 2026 12:03:00 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZS07-00000000DkJ-2SzT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:02:57 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BZC092009618;
	Fri, 4 Dec 2026 12:02:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=72OcevrIsAo6CKQZh+f+OaR+4rHgbl
	0bGFZvQL1I2Wo=; b=hTXgdTpUZSoQdcHGLzOsC/gVzilD3LDnRFsPBANlQ6JmTS
	0s0KjQtTPt4wKJwaIEtJhm9bsifgbT2lK4PCDcmcTFLluHqwh43TlMkdqMxPbzgY
	chKO1ZrcqClmUhxmEuHuWXqWU2fclA6NYRsAUegX5PbyIRn1/gMMNzBI5YXulCtO
	QC39e9yjE/Rnhmc4bNkkrJaplTOsLK2rl/HpyE89aTNbVvDCQ2bAhr13By6qN9rb
	tZSArIn7EgWIuZm1ZIvI+lxlHasrCmQ38TBIztu6IcxEaTf+weq8GtCauGYeETzD
	VccZXoaz06UF28cDVFL49mVqMcR/kQUdfArfarbg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgeseag-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:02:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJVDc890273;
	Fri, 4 Dec 2026 12:02:32 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9t52p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:02:31 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4C2S0p43319638
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:02:28 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 190B62004B;
	Fri,  4 Dec 2026 12:02:28 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1F0782004D;
	Fri,  4 Dec 2026 12:02:27 +0000 (GMT)
Received: from osiris (unknown [9.111.44.9])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 12:02:27 +0000 (GMT)
Date: Fri, 4 Dec 2026 13:02:25 +0100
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
Subject: Re: [PATCH v4 11/25] s390: tools: Share arm64/kvm headers
Message-ID: <20261204120225.18582Bcc-hca@linux.ibm.com>
References: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
 <20261127-sysreg-v4-11-a6318d18aab5@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-sysreg-v4-11-a6318d18aab5@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX/QJudpjPF09+
 mxeQOJY+oK+Zw4PrAgi5vx1l3j6rd8ed7L/dm9BUjO9lNaXaWe2dIjIsd0wcJLDz+x9IsmIUQg/
 ZseYKOHBisugAHeuGiOhuv3WPW/8l/QyDOIAnpi1X53rlrUIyGfifa6p8kviIyQcy14ClXqSh/N
 hw0upd5lksOQ+6A/CFic49neQkR0yvypSs4pDSnT9jIDxaigM5NvA/+YUZsIsWyHip01ZqdCTHb
 x/GN9qw1p+GmkWEoXdKYvmVGv8uJOjwrOnPLeeCeKj9J1peOEbnnHI4g75dWtPu6aJQqDEeaH3F
 UukZcRiooeTXFl82tzguytxTApklmni1+nmZHhckQ5iRRoUTIixj6dcZpjAJwZ2bUkHKtigd0pH
 65tQ4l6XqVV3Fs/oCoCntVQWc3/rCVAsmOhWq4/OQtBYJZprf2YEaBOI3y2i3D3eiPRRwhxuuRG
 ndJI01/8cG/NRyH7hDQ==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12abd8 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=lwSp_BoBMkkt-vd9VYYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: JRZLZ8NoyUeMu5NsFjD72YgFFn5L3W_f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX2P983n2X2qyn
 rhbEnopIbG5ND3cSE/gLGQ/j6dn/dMG+mkCgGPlTs5x8HkoUDWmZahSaxlMzLFLcpf0gXd2HOm0
 jMSnUCCxrMqjMG9DwegAH+VxFyEHOjU=
X-Proofpoint-ORIG-GUID: JRZLZ8NoyUeMu5NsFjD72YgFFn5L3W_f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1011 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_040255_802363_7EFEEC5F 
X-CRM114-Status: GOOD (  13.20  )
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

On Fri, Nov 27, 2026 at 03:22:14PM +0100, Steffen Eiden wrote:
> In addition to sharing headers in arch/arm64/include/{asm, uapi/asm}
> also allow to share headers in arch/arm64/kvm which provide local KVM
> definitions.
> 
> Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> ---
>  arch/s390/tools/Makefile.arm64h | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)

Acked-by: Heiko Carstens <hca@linux.ibm.com>

