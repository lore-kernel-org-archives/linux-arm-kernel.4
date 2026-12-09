Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBAA606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eB+GW9E7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVD2wrgB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NxEILT4L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EtcHoaN4BCoxilF73eRHg3v/BOz3dkPW6arMXi4fSGQ=; b=eB+GW9E7BtrS1+
	mOAdyQQOVlUa0Xlv4mgejiXOQ1fga6gK68k8yb9mkU66W45ImuT+vb/RpgZMi2d5y6LhcOjLjyM3P
	sEf9aL80LkzpQS1najD/fnrewwjd5uSisvaz/xbmE7345kAT22Vgy3Ck9cZFwQHsH2dGOqh6e2fvy
	kfXNafQHBEaRvegumdeYsMrobOeBvV0Kx10g/YnLc7MkZvsSln1MqJhKMWRbbi/KZXnz6JOPS+pti
	jSPPjz3gcdxvK5CSnyptvRLk4ILXYPS8mnDcD4r3ybC+Z1MdzEfJZZezEzlxEMMR4JfAZWzYEmSvU
	gbpk9XOf2LzJnUnNLkFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEVV-0000000BU0Q-44X0;
	Wed, 09 Dec 2026 10:02:41 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEUw-0000000BTwd-00Fi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:02:40 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aY9F709076
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 10:02:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=EtcHoaN4BCo
	xilF73eRHg3v/BOz3dkPW6arMXi4fSGQ=; b=AVD2wrgBoWHsYH0Hmoq5tR1hS4Y
	hek8S8DCLTNXyXgWGzj/Zib2oBYL45Hc7z1m2E523JY3sgDjwUwy9VqKS7ZPbjfI
	SQ9UhPT0NXHqR7alOBx6Hx9PZLOS6kyX3wV6MjB/DH3BN2ioVMHCoc+Utj5kEP8/
	LhIUTb8KpLdLp2j3x0EgivOKoHw7oSqIa2rLM7x5pVK7xUlAIgV+bc9Jbb8j7pQU
	xjPRzUtAcMqxmhn6ki8mzRJxh7mv+1NwaiFCoNwowDffXjWK7dWdQPSCqLLpH6Sa
	jTUUkRbiZSyQbl6ZXVYg8+mE+Ptlmkd5OPqk4nuQNy2opVu44w/U9X6+tQQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92s8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 10:02:04 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so2216141eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 02:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810524; x=1797415324; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtcHoaN4BCoxilF73eRHg3v/BOz3dkPW6arMXi4fSGQ=;
        b=NxEILT4LQSdLoRd9tSiy8ygXtOBfIMJ+4qMSshuRfk5ZGIB9NKLLdfPjObf7dgHsD6
         DS7mXaM3wbPwq1cRLrAO2V7i4+R799YUsHIqyKP+t1yoWk3Do/paBDPB+/XkVzIhPh6t
         kmCoA25uGzqit6yKQOf+/bUVLMUudx7W0wL1CAPIfY0EJLfLqqLfDMGcQabt5BeEnCXS
         i1jtIILjEWniUumIQa9tuEAQTuwlNewHC7qQMFw5WZsyiUOPc9F3KM9Iv6NV6FqeBvSW
         ehfoJUnyTh6tTD1QJIFCDBZs+2/tcUb3iDCkoB083HSIJf5GlzsLuCHp4yvpmebtNNoN
         TONA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810524; x=1797415324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EtcHoaN4BCoxilF73eRHg3v/BOz3dkPW6arMXi4fSGQ=;
        b=DeWEqnqJatZiLZz7uFXkwGwZHbVcYxSCLgekF1UHfXloqU+9z3dauSkfMNswIUwiff
         e1MTwqKC+3ji8/LsfDKzsV7g+bmqsD8sTKGRFCVS12Ub9Hfc0hmv7XNdSn60MiTCz4AB
         EaAncQdnSTunhNZgVB6AFs83VcprafIAz9jn1V6MeK4IQjuCQSNgNAJq8JVnPGlC4T2j
         xtSAa/WRhhInTOOifUl4Hj2COlASzBaJXsyH2TAEVuIQ/2uIQEjY4a/PRITDHG6g9Dk3
         u2Xyup0dGb7ScU5+0+xwkMeWbKi75MLW8LFcQaMDCxQzieb8zZ3puFYAlI+8HfQJT4Kx
         xaDA==
X-Forwarded-Encrypted: i=1; AL+hErEy4MRAcPLywVdfgiAX0Yn6A3T/SvNoPrI3oQR9K7zBy8BvSHM9D3+niYZ17lx9hVE4Jth0nN+INKFUYnWPuK6j@lists.infradead.org
X-Gm-Message-State: AB4q+uFPMuXV3UeZQAQNXH5fVHynvl7vv86Mqpo48dGS7UJxHVVZbpYM
	lqWlxHDPD+JFwgewqGlQxCmEEgmdDWw2T9Q4MBvQPJesQPTn2Un9xjvebBUVqgwgeqlfqpLVCuq
	2owq+ojA+QVsrNNfx0z88UFb7TOemlypjucJB5B6xoYGQqcyyViYlGs5r1nkFJAFlKe+VN7q4zm
	S3bQ==
X-Gm-Gg: AZFdTZcVoYEU+FpEKsBl4D/um6hWlkzVf7OI19PRc3geUNAPl78Ti2wQMlI11HsuDKt
	oSzR+7/qVOm1v43sTuRcAJmjedJ6AVgk4p1N7/CO4+1i/v944Byn0sZumLBqPrYcyCC3XLRJvIs
	5DBRYye8FBkfLJG6mZ+fy3u0+kvqMNV+syWb/DoTSPBe3CeMdc1/WnIu12cHGOzvYB7L7YyGjif
	lNZB2CEQo2nH+1bjhu+vLzIFI8xB+LSOP2ozVUoF+7WAVX5b0hRA/va3UJNfvjH77MowIli9Bzs
	zY/Erkdao1rvX9ozJiF+Y3ndL+fF2CTwpt47eBOUzt2iQV2uVOt4YDkFCue0D9G2a8WAUQzqCXN
	PVBSKVU4KvxxbANtniCPoTDBFuEdcJQW506degoC6gVSR+bEB0h30F5N7YC885P43wb9CrLEjaS
	VIj5LNzmqMLHHkwVzC3MXomdK1n6G8YHCd+Jj2Cnkdfz9iAB36WIID1VsM+ey4x3ym8w==
X-Received: by 2002:a05:693c:6312:b0:369:fbc1:89c2 with SMTP id 5a478bee46e88-389bc4fc8bfmr2372735eec.8.1796810523879;
        Wed, 09 Dec 2026 02:02:03 -0800 (PST)
X-Received: by 2002:a05:693c:6312:b0:369:fbc1:89c2 with SMTP id 5a478bee46e88-389bc4fc8bfmr2372702eec.8.1796810523339;
        Wed, 09 Dec 2026 02:02:03 -0800 (PST)
Received: from hu-nirjroy-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm7061063eec.21.2026.12.09.02.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:02:02 -0800 (PST)
From: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>
Cc: Gavin Shan <gshan@redhat.com>, Linu Cherian <linu.cherian@arm.com>,
        Anshuman Khandual <anshuman.khandual@arm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, nirjhar.roy@oss.qualcomm.com
Subject: [PATCH 1/2] arm64: cputype: Add Qualcomm Oryon-104 definitions
Date: Wed,  9 Dec 2026 15:30:53 +0530
Message-Id: <4ee78c374c20e9c9f141d2e03733bd6f08d4b1b1.1796810195.git.nirjhar.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
References: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b19271d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=5GrQGLK7XNvP-lp9pvoA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX6rw9A472dYLr
 qHYqJh9oKw6YpeHF04H+tba1ArSH7CTncODurmXk+DBdCIPUDuW6YqgpG40C1zPRn/8cydBfN0j
 9DY+KbIzCKIqPuPfhFbgVgg/CH+reEY2Ipl5Azgc33gdwbDYl2OGs5pEjfbYpqjdHsIApj6SRQF
 vdHOkkioCcIVYaOgOg+EgIVFmBxUlj6HsU9vZAJBx2ah1VySxEP9uo1iBFnPZvgIaIXE8E6ZiA8
 A68eVnFYy18Cx8upmpfQT640iikXpXrn06sDm8xWPvEK2LplDOHX8ppX+DAtdTHleb1BNzfmmRg
 EORtoDrKGDitDobo7GqRZ36+Py8J0TWMAZx3MfI16pKhziQg64zEVTxb6VtQwwLPUzKtlEOy9vc
 riUM6HP/WDUkbe3mWhwlSKUzYMHglDGjnbV94uK8HQ2auBPJfwPhwV68GCUFyuQiSz/FwK1j0tJ
 BQzagYgR19OKzyOjl8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfXzBcLmilFlns5
 pAC1b2TKk6zLlcxsdLVyK+1hpc3dw5ra+XIWmPVtf4Ternr6/ZOLJaDJsHRXwKXxsjzMK4iAccn
 BTq9XsCFav74wqEB3ove/b1dbtPpOw4=
X-Proofpoint-ORIG-GUID: r4-nu4TtYmbHh4sKcwdEuZeLi9MysjeD
X-Proofpoint-GUID: r4-nu4TtYmbHh4sKcwdEuZeLi9MysjeD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_020232_058884_17D0C1DB 
X-CRM114-Status: GOOD (  13.29  )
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

Add CPU part and model macro definitions for Qualcomm Oryon-104, used in
the C1000 data center SoC.

Signed-off-by: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
---
 arch/arm64/include/asm/cputype.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index 6002d1d5f55f..7a2fd5f8cf13 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -132,6 +132,7 @@
 #define QCOM_CPU_PART_KRYO_4XX_GOLD	0x804
 #define QCOM_CPU_PART_KRYO_4XX_SILVER	0x805
 #define QCOM_CPU_PART_ORYON_X1		0x001
+#define QCOM_CPU_PART_ORYON_104		0x104
 
 #define NVIDIA_CPU_PART_DENVER		0x003
 #define NVIDIA_CPU_PART_CARMEL		0x004
@@ -222,6 +223,7 @@
 #define MIDR_QCOM_KRYO_4XX_GOLD MIDR_CPU_MODEL(ARM_CPU_IMP_QCOM, QCOM_CPU_PART_KRYO_4XX_GOLD)
 #define MIDR_QCOM_KRYO_4XX_SILVER MIDR_CPU_MODEL(ARM_CPU_IMP_QCOM, QCOM_CPU_PART_KRYO_4XX_SILVER)
 #define MIDR_QCOM_ORYON_X1 MIDR_CPU_MODEL(ARM_CPU_IMP_QCOM, QCOM_CPU_PART_ORYON_X1)
+#define MIDR_QCOM_ORYON_104 MIDR_CPU_MODEL(ARM_CPU_IMP_QCOM, QCOM_CPU_PART_ORYON_104)
 
 /*
  * NOTES:
-- 
2.34.1


