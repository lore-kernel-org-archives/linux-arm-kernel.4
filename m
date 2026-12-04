Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5650F606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Htpxh5Qp;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rd70gApt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pWNsHIY1lG6U6jss7FvjXEnX2SNSOxOoDyY34PTaF4Q=; b=Htpxh5QpZwWdT1
	T8k5vuVTX74p6qnuewq3QsmuwKZjPPHStfF+ivn6dGhJv9KZztQTuCjsj+H/3u2r52og7ZPhfa8cu
	G7W83a3/+lhsKMF0OdmQbeEyuGzWMtXgVrT4/BzL0N8spdKm622ILkMy8SNWH3BIdVoyf2ie2LOPb
	lbsjQUJUAlhbbrdgMBb/oc6g0A5dvYswjeJoiysqoiH5PmQtqUzhx1NSZEzA/10ZS7JBPSkNv1/mc
	tXFeO0WseT8eV7vk3ybaEdWYm1F9uHWSCB2RB08Z/1ZRsIuWlwiFQYa73U5GB45k0yBk5p8Qs3g2f
	yOWgZCYVRMTQajtFFfmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSuC-00000000LvN-16kF;
	Fri, 04 Dec 2026 13:00:52 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSto-00000000Lsf-49EM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:00:51 +0000
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BZ2JQ2003204;
	Fri, 4 Dec 2026 12:59:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=pWNsHIY1lG6U6jss7
	FvjXEnX2SNSOxOoDyY34PTaF4Q=; b=rd70gAptEpZ8cyXpj48iO6dYccArYFjx0
	J4NfmmzocJ9OoFD57KTZY9pPOdB9M17JzKEi3ZALBtY6lVX3+TuYpcBeg/tjBFPu
	5Z2KwnrRHYw4yJuwnt9cs5UPrfhJAhKLjS48VyfmXrPEowtmQRMXWr8/+Kerdb68
	GnwUt6tICcSUeLrAW2jM+DE3vSQfj96LnlE+5BR7Ex17ihciAEFipxezsiAAwJvt
	xp82uL9iRkfRZ2L1Us+BssffLLW36tM0oR+AIonTmsjc15yIusC6dBQLyUeQWOCm
	O56TABcl71B5TZpyOUXCQ8Rkkv2w+Qu+o4CPAPY5CvWi8Gyuu25YA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg1kuh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:59:51 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJIJ62050949;
	Fri, 4 Dec 2026 12:59:51 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h9cwkf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:59:50 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CxlUB45613452
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:59:47 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 11DA020043;
	Fri,  4 Dec 2026 12:59:47 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 965EB20040;
	Fri,  4 Dec 2026 12:59:46 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:59:46 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
To: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev,
        joey.gouly@arm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
        catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
        gra@linux.ibm.com, borntraeger@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, david@kernel.org, hca@linux.ibm.com,
        gor@linux.ibm.com, agordeev@linux.ibm.com, svens@linux.ibm.com,
        fritz@linux.ibm.com, ggala@linux.ibm.com, hari55@linux.ibm.com,
        brueckner@linux.ibm.com, nrb@linux.ibm.com, Ulrich.Weigand@de.ibm.com,
        arnd@arndb.de, pbonzini@redhat.com
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, Steffen Eiden <seiden@linux.ibm.com>
Subject: [PATCH] arm64: Remove unused gicv5 include
Date: Fri,  4 Dec 2026 13:59:45 +0100
Message-ID: <20261204125945.4088167-1-seiden@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-sysreg-v4-6-a6318d18aab5@linux.ibm.com>
References: <20261127-sysreg-v4-6-a6318d18aab5@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: -_OuRuB4twJoh3f4VIOWHoYrgkI2L3mA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MCBTYWx0ZWRfX5eh1AxXjjiSW
 ZSxBVovIylbqoVfS54uGrABk0EHR6ckgXB5y/2CrgIstTzj7H2PrrDcELbg3t+lMu13LU59RCS1
 lpqC8ZTO200rNNd0XKikdl4SsNP/RaQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MCBTYWx0ZWRfX/+E3sL4NPXBy
 w95/YSVLBINec3q/sE2anImFgqHd2s+zdLGHSgVmsf95tE6V4c8WRO4deiE88/OANsRqlv7XsAC
 VIBEJz8xAfw8vUO4RVb+atw0JgJBpyhRcGd5HjWNTG5f8gINIedtHfbHC51a5x4JPAWnVr+WsIN
 +r03xhSnYmS1h8GAP2tCBuot+Y5cAHo2IiAjl7KfKPjnl57xXWW6K7YxB3v95wnSkB0EXge2m2e
 1V2gH2WxHqJMM6d+j7edowYVE0p14A2c+ozvi/3zjGikLvM1dsHJCdxfgajlvv+1lGh6xIGniik
 Aom1Dz9x26D8kknVSZCVHuDz0Tiy1As1auVGsnwa3mtzZStW7r/EDImkWVQ75IQNZt7AkfFG5rA
 kOc/TgSJW/MHc6l2x0XwSHVnw9qOfJJFCNAWRwvbH5Ukv9G6U/SYMejt5AT9AyW91ucXs3a61Cs
 H4Qlt7SoSJElJTOPDxg==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b12b947 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=00yBYZWjQOwLG7g3P7QA:9
X-Proofpoint-GUID: -_OuRuB4twJoh3f4VIOWHoYrgkI2L3mA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_050050_501392_A8E9D3AE 
X-CRM114-Status: GOOD (  12.72  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The removed include was not used anyways and hinders s390 to include
this header.

Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---

Fixing up the picked patch [1] as per Marcs suggestion.

based on kvm-arm64/sysregs-s390

	Steffen
[1] https://lore.kernel.org/all/20261127-sysreg-v4-6-a6318d18aab5@linux.ibm.com
---
 include/kvm/arm_arch_timer.h | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index dcffad87b88f..6d8aa34ba78e 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -10,11 +10,6 @@
 #include <linux/clocksource.h>
 #include <linux/hrtimer.h>
 
-/* no GICv5 for s390 */
-#ifndef __s390__
-#include <linux/irqchip/arm-gic-v5.h>
-#endif /* !__s390__ */
-
 enum kvm_arch_timers {
 	TIMER_PTIMER,
 	TIMER_VTIMER,
-- 
2.56.1


