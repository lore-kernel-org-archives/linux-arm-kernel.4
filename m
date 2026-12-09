Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33398606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yc01Tjau;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpLk70VZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4mjgi2z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=; b=yc01Tjau/o8sOY
	pfkmGOBBj03vnJKUMCqPrIQc8AXry70jx+c76YurBmVzdQnUa/keJkVLVOpBa+2xXqT5ZKFKw6g+r
	60+eT7JCpbkbqxHfuC8PpM8wwXRg5/yy/Ylr6r3KvCVPjZwBmuOfGmTv2RSxNOVOhMfAuUnGTfRiQ
	JTqDQDNikWgPUOqOeQlE42Blw/z1TNz+MIrddgChlo1upLponV3IjQwE5jmO3/+R7MOfo23d6v2uy
	YzYJac80MaHcYdpRkec1gUgsB8ddib7sjRzcm7g8Xi3GIU4m5q1uXeI6tz+CzjKd9gHnHb4NQRoGC
	m40aCOytz2o3Qp9JZQ1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJIP-0000000COOw-1He6;
	Wed, 09 Dec 2026 15:09:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJIG-0000000COFe-0eXY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:09:22 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmtU3088619
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 15:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=; b=jpLk70VZSoUI2OwW
	HXF8b/mrSR7vGq5natAF5vEN55UHmHL9h9NfOImPjKG6LAJjxOfqDuNZEFsETpew
	LbeT5v08bmNWZ44FljBjccdu2pZjZplruFNA6XhgSQPicbCZX8XYrOu4QfVWdd+i
	85OQnQuWjnQBab3uD9lKoqKj3jifrMa6Qt8oO4HAxftoJB0E89vpuruFZLXwCpE+
	UYVF3Ayn201zioRdwpmINUjS1lEhReJG0uaQP1RKI1DDMv4qNAOx5lRIssJf8Fdw
	VLeFb/Mg/BFDSmNqzcnITFghdyTHm3IHXkorDeQ041uTIqU3GdtuM/Wf9CW3E7yZ
	K+FRJw==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t6p9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 15:09:19 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67c1c64551bso129280d50.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828958; x=1797433758; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=;
        b=C4mjgi2z8kr2kb1FnKTFFrfveGDmW3USi7AqRtINQEnVvTGdK5g1uFwoN20XSJM3GW
         FhMP0xINFOFfDgYQyp4Hen2rvmkJwKXONFnUZUh8lp5hInzlU3RzYCnkNNKuexBnfBlb
         KASpjqnIuZLr1BPdFJ3BVj6bJ4EHNXWs5n0IMRT0a876R7AhwZ5veTVeFm30EPKR1H8z
         kqdytOedN8GJXJoDcbeiPWap9oLY2ipU8eFEC4yiCFAb7Mh8WlJDFOZFOuoxkJiuXngl
         bXhqWWRiwfwIXtEvA7RAdYPnHELSqXJBlzpNTmv//EQr0SAROeU35OFvULVru7c+Mpog
         tdHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828958; x=1797433758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=;
        b=IzFAyGdLUeyTXnI6wqBvHdU8TbBEoKu2YZ7StfVZiRSv1wecGgg0YHxHSnxlXZX+W0
         cpg1FMPXZJF/+PxvmAgv5tC7IFkSPyVgFy4qh0VplG+6Kig2LJkfmBwO/RLE8SxX3SFc
         1QL4NEIR4BfPGGUfK9RMk//9v9eQU0eKC0zXlPS9JuurLpvw5xaS43mQ2euRYEDmlvpS
         SBTUqVVO4r3lRwBFEyrGPXgm6QHXIY2Sji42kuQ/qyqg2O+WPXov7OB/63do9BRilcbg
         mohj7iciOcP0RpWGS8Upc9wUI0z+2+CFR3AEx3A+3EqxVBaXdReEJ6v+TTQ19s5J2xs4
         nHDQ==
X-Forwarded-Encrypted: i=1; AL+hErEMj/2rUR3KG3snOaT339OKOPaHSJT7P81enWszcHcS3lvIwDRihzqQj0yXDeWHmNj/8s2nv68H3yZx8YrSgcbl@lists.infradead.org
X-Gm-Message-State: APuU4Z/j83DANlGvCGgYod4TILsGlE7BbsC+p6aCquadLSNJMHGN+Ynw
	Hj1aTMeLJl4Kk9Q4yNwUL/v9jqFAW9pmXcfaJHpfoxe6aWJueu7d/GScakWuq4XemVlXqZ1gdPr
	zIObm2v087vym3S74dxnDYbicd9xDwOpUMBH0W6+iL/hLsdUsXagy1pSHunMIQBUPWxBiUb9c24
	vB/A==
X-Gm-Gg: AZFdTZcgodTLwBVtLfver4+PZJJj07AtRYNk1h8P1ardfFCcYS6qb/RUvih/PYRTKrG
	UXidzACe2eTsfeRUb+B8p/2NZBhcGU4Bx0QAro6S+1Uc0dVILwLc6b+ikXu2gXNVwnLmw28Qj9o
	arkO4VB0K0bfQg36MzGi8uhH973yN5elYxLtgs3NCK1X25XZa5jBw2k6SLQaZiBFKUt8aBrRjts
	ED7oC4n/xL7hb7hlnmKW66YYKRAe2BpVZYX+iz0ajFKcoPfIu5gVnBHe7p0X8dy4OwToRV4hL7S
	dp8cdxJAmx5qScOR8mCSoI999oLjeZ2Mi+F3hrKxvDxPGNWpZGtyYPS8ATJbXADUruR2aumMCBL
	PrMkvGwfTcMCMYRJhgFF6/HravbKiycU8Ud10NYPzJ48Bodet3DgZBSwsrtF9MUs4HK1ccIikM+
	26b7PrT6QEmdUzPT82l5rfpbj3MQYmqoxsrF9RjKQMzabb8xA33Hu75SwPlnzSa6I=
X-Received: by 2002:a05:690e:1248:b0:67c:2674:ec72 with SMTP id 956f58d0204a3-6802d94102cmr1646378d50.4.1796828958287;
        Wed, 09 Dec 2026 07:09:18 -0800 (PST)
X-Received: by 2002:a05:690e:1248:b0:67c:2674:ec72 with SMTP id 956f58d0204a3-6802d94102cmr1646336d50.4.1796828957646;
        Wed, 09 Dec 2026 07:09:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:43 +0100
Subject: [PATCH v25 11/11] crypto: qce - Communicate the base physical
 address to the dmaengine
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-qcom-qce-cmd-descr-v25-11-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2441;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=2ewockSla45S9rdZM5YiPDrB3QF7AckK9cEVfRpAEq8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79hXTicS4sbriSkl+WTQvfvIP1lErHcntT9
 u/w2WA+rz+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 w8o4EACKTbBYMsB35SHCZHBhMHzLjSRSaKvwxczLjWem97KsiwKn/rFdkoVml3ukk5e2wJVQAPH
 TVe9gw2rxIUyzJ5Ga2BIDIIPcec4N9ff3tGFdZVPxcQYs96yXSC/6rXjzZ94vXx8yNnD6KapHRw
 GIfJlao6gISHH0MPquv3Z8TFTCQgxfMi5vt/VZCc8MSCF01g5UVLiS8r7ea8W4JzoDqWhlsbNOD
 xNQOxU38hsxF7itrBl3QQ9m23vC9kux4sFWbegeHadgmLOsELukOCAoabtsHcFj02VeIy0MbLHZ
 txGM9ZAastNT+YhcXARD1pTXBo+y1ZyQOIjyxkrhD1xPlRux0A/CKEO6JGYV880rEEfWHh/YEFG
 C7p17ZP9yE2aAZ/UuGV0+ZUN3DjEjISo9nCOLeFbEQ+C0csxTK298laiHRLPTYvOR4tvsANq6Fj
 D4YZpI2CwvL9GnCymsv7V893YLr/c5U5cpZVppPZk90krG8vlr5ogyA5fXJVLqEvLAa4SU2tbx/
 NLtLfzNUVDl6esKEF4zaQ7aQPaGY6xyzzbCnXsdmyd6qsXwaR2TfN+eavEmSpjZusdkbJSR0owT
 65hjvcQPPpq2UUKHu4cKC3qvi2Cm9mmWWCTsN/SJ1nF+52xnKO1aDfANFMFeMPPmUwTzse2ye+9
 uU0gHfC8KXHQBVw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: Fc4Zqsa9HiVZ2p6j73q0rZfxT9c4avPf
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196f1f cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QVw0DAsdHoYNFEXwcCcA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXxnoQ7PVts9gC
 ChxOS8Ooff3Z2dTlRJ6gRAMxMW+bV34jkcNsCIXp5Wc1JrjjVQcLNC1CXTSoOZMn60h1TPlRM9l
 dUPt0yz8LUaTb3/3MgilAu3Jbr9izAQ=
X-Proofpoint-ORIG-GUID: Fc4Zqsa9HiVZ2p6j73q0rZfxT9c4avPf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXzsuMUYGa1p0y
 8H9tdQoLNOx9DiKh0j+TFST+tRFgVNAmIVNOnwDpuYtm7WUqSj2mvtyG03Wxs/Z7mqUPOYBz6Pt
 ymHMZlQuPgIeIwwXjeArnEgajCk8UWD0e5Hq1vN7pqA4CZuTzpW8DkQoI3yE8LvManMfRSbYd2R
 82G36sW0R6uBW7aZNbSxAMsCVwj+Z1cxY6HIePPx6aagSfGiYFeBM+bvJwWH6qfYos9qZSYx+1u
 +HGmj1uRqzQ8tYk77rNGP7UMV3LDwu6B3qbGoWkjqzvdvi9/IbJQmfG2OwlQAE1MDrBgx8SrReY
 C0/5OGeuLnBslfyD+IRcurcjkgG9nK7f8peeT65w3JCxkh6uc+Vzx3HR1wasR/sxyvh+lz3uFV1
 Rqdiar5Lg8N+LVKNTg4zkKF9QFI2NHj2qI588oHe6Xhp+9Cvp059zki0Ufd/vksjywy8FfXmXmG
 NP/aD5pHOR/e6UKqQEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_070920_344738_33E3ACC3 
X-CRM114-Status: GOOD (  17.65  )
X-Spam-Score: -1.5 (-)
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

In order to communicate to the BAM DMA engine which address should be
used as a scratchpad for dummy writes related to BAM pipe locking,
fill out the dedicated BAM peripheral config structure and pass it to
the DMA driver using dmaengine_slave_config().

Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c |  2 ++
 drivers/crypto/qce/dma.c  | 14 ++++++++++++++
 2 files changed, 16 insertions(+)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 198b826a797444aea4523dc209a8f8a5e8dc0301..cdd1abd9e0a1b40718c7ab1687338b9bd29b2d4e 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -290,6 +290,8 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
+	qce->base_phys = res.start;
+
 	ret = devm_qce_dma_request(qce);
 	if (ret)
 		return ret;
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index f6a8584eaeffcaef9b9bc91a2b91a95a358e6904..df45219603410d8e0870cb2574a4151a44ffe1e8 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -11,6 +11,7 @@
 
 #include "core.h"
 #include "dma.h"
+#include "regs-v5.h"
 
 #define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
 #define QCE_BAM_CMD_SGL_SIZE		128
@@ -108,8 +109,17 @@ void qce_write_dma(struct qce_device *qce, unsigned int offset, u32 val)
 
 int devm_qce_dma_request(struct qce_device *qce)
 {
+	struct bam_config peripheral_cfg = {
+		.lock_scratchpad_addr = (u32)qce->base_phys + REG_VERSION,
+	};
+	struct dma_slave_config cfg = {
+		.direction = DMA_MEM_TO_DEV,
+		.peripheral_config = &peripheral_cfg,
+		.peripheral_size = sizeof(peripheral_cfg),
+	};
 	struct qce_dma_data *dma = &qce->dma;
 	struct device *dev = qce->dev;
+	int ret;
 
 	dma->result_buf = devm_kmalloc(dev, QCE_RESULT_BUF_SZ + QCE_IGNORE_BUF_SZ, GFP_KERNEL);
 	if (!dma->result_buf)
@@ -125,6 +135,10 @@ int devm_qce_dma_request(struct qce_device *qce)
 		return dev_err_probe(dev, PTR_ERR(dma->rxchan),
 				     "Failed to get RX DMA channel\n");
 
+	ret = dmaengine_slave_config(dma->rxchan, &cfg);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure the RX DMA channel\n");
+
 	dma->bam_txn = devm_kzalloc(dev, sizeof(*dma->bam_txn), GFP_KERNEL);
 	if (!dma->bam_txn)
 		return -ENOMEM;

-- 
2.47.3


