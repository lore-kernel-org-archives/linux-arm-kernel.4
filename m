Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB851606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ri3OuJ/8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Irsa84gX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fXB+9NCR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pOcpgml/EHfc895HL/+e6T+BmWY6WioBzS2rdar0fZE=; b=ri3OuJ/8E0Rf8j
	yM/XQT9kbcB/UmaagLf7rBQD7X46Kn5DGB6dim+9yIiRvM7ASvMWM5kDVAPF1VlnAXTO7wctkqT4p
	C83Vce0KZfO6pfIQwvyb88Ws2kcCeK/LcF+wEwPh25wSXVmuikUObVEvFOfcrupbDwR+Xa8LLDCf9
	xIZdptGwDamH7m9oZ0jMu4SmBgBCqONxwCSnIEPx9rFgh1EJyZMR6C149biXk4ilUt9docYbCvTOp
	e3Rn6wciUXHUv/7BRcp9ZLIdlnwZ289beFr3P2JyMK/ZMPFlZNWyCIs1psf+VN0+rVsXUt+dRohPZ
	gyhCRxXiH684H4MjnUEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEVV-0000000BU0G-3fmZ;
	Wed, 09 Dec 2026 10:02:41 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEVK-0000000BTxP-11Yl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:02:40 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a6Jk3273185
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 10:02:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=pOcpgml/EHf
	c895HL/+e6T+BmWY6WioBzS2rdar0fZE=; b=Irsa84gXuinq6V2iAMWRM2UbJo2
	FHv7fm5Dz6UHwiwRobYDvMT3xR7pR6J/44kyPe+jhF414erQ1QQAI4xdqRXCRO1u
	i0hxwx39WCMVIyJiT0nLenasxAunw+PQX13YOy+7WSnJ6wzpkf1KCr82A+Csabjd
	HYWj2dyxp5lq9B8/Ns6Bho5Rb1FnGHmspgjrmKja83rp8LAmXuXCwGvtAXe//QL7
	ixbU5+/sPtAAVugQg62UDcllzcdwqVDjyiyzM9V8+hgnRIwUGIyAUjyNA006J3RS
	1lPCJAaHWmJ6xVcObg0UmcaALmCYCdKWhBXGvWFQSIrUB1OocBJFxbBdhAA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9x8a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 10:02:29 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1129929eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 02:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810548; x=1797415348; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOcpgml/EHfc895HL/+e6T+BmWY6WioBzS2rdar0fZE=;
        b=fXB+9NCR/fFfEFkNmeax58tHev80aYsz6Ccf5TbCzohzOr7wt27nJOPXoyn9Par5h5
         rq+Gymd6bhllD4dleABA0djkUUWs33Tf/1R+LY/y//SBSz41ZdDiILcagTNIuwtj2l5n
         IDb64Hu2ff/55K1JGar0DeFtukb6KUBJL7QTth8LzS1ldZ6G+Tot6nLX0bsYlcIzs1BK
         aIWrh8kaW50IKw7BTpw+1P1K1OjrLfDT0kYC2UpWMO4SlxBlm8cFjCN4IA8kE3KQdt4v
         uwoWkP0A5p84mJv/UA7YP5HF5mrk9SQMw2o/vGx6pTr7yD59kLiLklqXCac2kv1fuFx3
         rPIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810548; x=1797415348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOcpgml/EHfc895HL/+e6T+BmWY6WioBzS2rdar0fZE=;
        b=m61DHxJ25Lhf/2tu/XhoZQzlQALMb4wtHEhx15Yyyd/AzCQkPwEWiuJVTnJcgHjW5E
         2T0HseqfzMbmzseAoWYjfD/RC2jx8kZp9Wk8UJQt47J2SKdM8ni7E4lYjIyyEHYPXDSY
         fUX2ETbIUjshe5EGcimbhKSnUbMdZS23MS7VdGIbnvchQGlCdTTKRHeuCDgUaq5ahVP3
         HEONn+ujz5Lwu8AuZh7tvZDuD1OjtkA1rUb0Nj1GHb3QxcDpzdA4EEnQLi0bZ2o5W6bZ
         3+5ZQwxqFdueLGV766Ia84XEqJDrUvPlQ0um+QsKI2dAnRJWLHna2wxBCAJOopOU42wC
         ogqQ==
X-Forwarded-Encrypted: i=1; AL+hErF+KtK+8P6x5E0QYdI1Gpiexjk86DISlIv9AN+vvw3Ep6QGEdx9O8QAxnBaaGdWUjmzRfg7iooiElkacmvnNXXZ@lists.infradead.org
X-Gm-Message-State: AB4q+uEn/gtYwLU+QfY7pxnz/V+OWvqxczAyt9LIxYPo8ZPYGQgbRzzS
	ViZG/6js6OvnOIinrSzuNFL/yt4WNqR1NbawBxcP9SYYueS05KWVVAeYjot8c+gR4W6qvIOePpc
	hYjuQw/bRf2CbefkPLcfd21Bv232gTT8ezXhDDzLOesf+Q7mw6FAd4BaE9R0F2cVNPMF3Q0Ran/
	L4Rw==
X-Gm-Gg: AZFdTZd133VyOYP50PFHtGmDGM8mkQfchPBLYXXxSmSqYbHIIOpsl36Gdch/FQO4MC+
	M32V8+fS7FLKFGGeKOFlPbk6Xq8anxVMYIdm4C2o4zUeRDGj++yjA1W7ur9QCV4bclSZMgEloUh
	MjL/tvqffz3znHcsFfMzX2KFbIHnnga88MR7vFIIg4WjQeUJVjfzKsoqLFpLuQMiwflF1XyP5aQ
	v+BjzSjPUf9znkJK7+hkkOD/AlkcRfvE9ux6BOmJw/SBXRu22bNYWE4MKoFOQZwSlbH5DCPXqD9
	G+rSF10Lm8z3C5FnYNDcihYH8r+nVodeG09rPWh2CgQfaeDDOYAzS/FxGsni2RgJ+XsKr2dRKwv
	PCCAgQ0YotKhU1gg6kiRpGB5gomklaiTEhBIxFk5cM6ZqIgQSvu8BrLQ77aDRlKv6F7zn0lYnsw
	cwrZLOYvAC3iV4r4bWua5p6ljOzXo1je3PMmzah1S3N/kmcmwsZQ3BbolggO2RNERfUQ==
X-Received: by 2002:a05:7301:1824:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-389bc5b7147mr1955656eec.26.1796810548166;
        Wed, 09 Dec 2026 02:02:28 -0800 (PST)
X-Received: by 2002:a05:7301:1824:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-389bc5b7147mr1955626eec.26.1796810547460;
        Wed, 09 Dec 2026 02:02:27 -0800 (PST)
Received: from hu-nirjroy-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm7061063eec.21.2026.12.09.02.02.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:02:27 -0800 (PST)
From: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>
Cc: Gavin Shan <gshan@redhat.com>, Linu Cherian <linu.cherian@arm.com>,
        Anshuman Khandual <anshuman.khandual@arm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, nirjhar.roy@oss.qualcomm.com
Subject: [PATCH 2/2] arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist
Date: Wed,  9 Dec 2026 15:30:54 +0530
Message-Id: <72f10d25c6a790297a9932c869887d5f8532a5c7.1796810195.git.nirjhar.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
References: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b192735 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=cFu3X0gEZ_VGLc87_YoA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: IZqKs6zrA3ms7aTYDm-_7aLkSQwj7_Bp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX33wULd+dguVH
 4pEdG/QdU4xiB4QPi6RPZIZoub+TeNlMLOtNpnoZ0mg8srdZnWL06eEOc2ToXguXYuD9zLFCxVI
 lcwSo1BPF+ZSNHVBATksDjCiy28E0G6PNfJwZy80vW2JCgvBkMxeMODlJLDl+kETkNM4p0RNRwg
 IcBDbSqNqf8PZxG5IPnl1EpShZvzLErsD0sdo2GCyln+lDWdILjfhP/1quds/rYQBIxy7DLRuYU
 kG2pCOvkeAxvLz91AwWO9bpXAZykYxvwdoYTlOlzdkpLv/oMw7Q5ONQpf2jvAwJszvwJFf8V5Fg
 2Cy0B8leluY/RUnnTNtH7cmtr32DsLcDYLx8UDv2yMGEhExYpTM2ueoPKK9w7ltDVv6Lq7deTPD
 8nmfqjeD+LFa7kGwmdZgbP5hTO98yLi2jZ6OUcAFgyLuz4gtnHV/Q1heLmT6iCf4zMFBCpob5Iq
 GySwvHHk+71Uh+mkP+Q==
X-Proofpoint-GUID: IZqKs6zrA3ms7aTYDm-_7aLkSQwj7_Bp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX0on6N2WyZulA
 HSTiV3f4DpDEDabtkQjfA4hVfw45aRCzNYmX8rmR9/wpobWuVdM15A89LXf4hg8O+ZiX0jY0U2M
 /u1rMMSaWA86IteNuEaT03luINBQkT8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_020232_058823_759C243D 
X-CRM114-Status: GOOD (  11.80  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Qualcomm Oryon-104 to the BBML3 allowlist so the kernel can detect
and enable the feature.

Signed-off-by: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
---
 arch/arm64/kernel/cpufeature.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index c9c9a6889455..83609e5af9d1 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2029,6 +2029,7 @@ bool cpu_supports_bbml3(void)
 		/* Erratum 3683289 fixed in r1p1 */
 		MIDR_RANGE(MIDR_C1_ULTRA, 1, 1, 0xf, 0xf),
 		MIDR_RANGE(MIDR_C1_PREMIUM, 1, 1, 0xf, 0xf),
+		MIDR_RANGE(MIDR_QCOM_ORYON_104, 6, 0, 6, 0xf),
 		{}
 	};
 	u64 mmfr2 = __read_sysreg_by_encoding(SYS_ID_AA64MMFR2_EL1);
-- 
2.34.1


