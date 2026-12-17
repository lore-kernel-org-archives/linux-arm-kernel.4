Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5FA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 15:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EDcciY2a;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jse6pXnP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NeXdZ3hi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Izm7BjTx8pvuGfcPmd0+BSHFQOGDLB5WG+egaIQ6Luo=; b=EDcciY2aj/2ssCjZVbak70iJ/A
	jeXZyD+f8Dub8xsVUcnqUtkd8tZGpQUdVp6+IfIh857PaA78lLqu57P1DdfaJjSBSYjZxvn3MxWQq
	+VwCVAq4nAAHEhE21dYKx3Jg+0Sp5tpDEjNBhlsSU3I/YBSET/vNmprfehDof+gmEhcrBOQ4jEOIW
	WE6oGqQ15Dy+r63HscnFT9lWjw/6Acl2SZgbr5/Wx6AF+TAeZ9InghmcFDMJ/Gfohx7Xn4pFg370d
	X96eHq6PVFNFLVvUpiPst3iYKo6MvzBdY4fGzYgxjzoisZDaKHozTzM5d6sbVsKrnllQJgfG4iHhX
	QGF5TuhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDZ7-0000000HDp2-0RYd;
	Thu, 17 Dec 2026 15:38:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDZ3-0000000HDoV-46KQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 15:38:43 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcbjf1021867
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 15:38:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Izm7BjTx8pvuGfcPmd0+BS
	HFQOGDLB5WG+egaIQ6Luo=; b=Jse6pXnPjP8WhifqerCO+XMOohEk44IWVDE8wY
	xYGEv5zR8wcomtInD95Bf373lBsQlAzwhzxIjttp3XNcbNE0ORtqVr6T2CTjGOZz
	v9epGSNxfzbUXuCGWBhWy25uunhiVUvW2J2Ri0R66InHYUDMFoDn2i7L2gE7gODl
	mDEXKbvc7LGU0YfeXYeAb55FdGx8azM/Qp+j60NldxYOnjTeL2e0OtTiUZjS9zg2
	CVJydKR+S/SzwXnP3/veVCxiJj6ndA+ISHzS5a/iSC8sffywjtj2E7UdevOXM2Nt
	b+WsrN6Djb///MZ/UwoZq0+D7ZFpffkObEnCMK+EEcqWj4Lg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2swge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 15:38:40 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so499500241.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 07:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797521920; x=1798126720; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Izm7BjTx8pvuGfcPmd0+BSHFQOGDLB5WG+egaIQ6Luo=;
        b=NeXdZ3hikRZXMixBB+h/LB/10kvEg1SoS9Y3L3GaqJyC97Ke+rGdbuJL/owx0vniRc
         PcrKf8MkMmq3HW7nkCenJigeTAVb0kq5Xa/ibF2lm+iYDCT3AN7Rh7XXcQg5exhwmmBX
         AMEF93YQd68SLoWBarmYB9Op0VNitgI8aEYS+w4zni6f6cI73gR/l6WjgUiVvBQZq/P8
         6R4AoVarBC9VDsQO7Wnc0PrIj9zElonexmylZMAZKT2uk5FIkGQ6yrM8+P+sOQWMOaYS
         a5DbEngSc5jRo+COVzkDPJN9efrlIept20ThxffPl3fl60f6KsHxUBIs+H972V09yMBs
         rZDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521920; x=1798126720;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Izm7BjTx8pvuGfcPmd0+BSHFQOGDLB5WG+egaIQ6Luo=;
        b=lBp+TkFl6UTdcLmNLX8MBX//gtF2oqWkPf2tSzaVPkvmSjovNu6OTEWVfOb9c5mYm/
         TykzPrF22H08MHjEPlEMOp/YxAwbhnhpaPaacmIIwlEaKhCnb4OCGqiePMhNDRH9XWpt
         lrCgwAZeTvBgt5dTmGuuOgBkJl+p4+WYenX86Hww3Aw0x+1V9G5/1bkvmA6l18XRrEGh
         vh3CTfvRsXk7V7H3lCwsjKT5ViOK7XrDxxLgb2lMrmymMuTIAJsH9u4hLkYn6fUmhmG0
         usVK0soDrHabAoiBWmgHz9NIVIz6j4XgrQ8afa7MqKpWlY6SNBcSON5sN1vxhGqb6O1c
         tGyw==
X-Forwarded-Encrypted: i=1; AL+hErH2OpdEW/mP+EqfqL6nKUYhehEdJdr0+81by4DRQFz+me2J/BSLJVGtFmcakWv5KhEfSWMu6MLuvKXfz3D8hkeG@lists.infradead.org
X-Gm-Message-State: AB4q+uEi+kWCUpTECK7qUiUOh3OddPU2i2LNsuobay7Gj1KbLtEkz61o
	6SZ3c/BJvv4+M0TmYfPiLm7IpIAwpKhouN9U8h9t641R/At/FgHFVR5XQFmd7F5EbS3J72/Hp8v
	iRGM/dfSWRFhJnhWjsb0FyrX4Kd3dDG6e8pYmlhMxJoY9tYE7BgFu2l6R2hj7GvpSsk6eChXdcW
	B5fg==
X-Gm-Gg: AZFdTZdrNxAjoophVizHGPQ5SwrDMLzumhUQIOMnTIqncV3U/Hiv+7TZNH/TntybPMM
	Stv1SSydIzCI4pufKmxWQXbj3aYNuL75aLEzOjMYPZscyem3OWYBGwv7ytEX1JrPJhsg5W2a0ei
	OC+Hm0sSy6JlIqqHay7WdvnrRVH6QzzHjwrPON1jOAWvG15rS1B31sGTA61UW+ospbUWrRYVlTT
	l/E6IX7BYQki78UFZxu7OKLqIiS16fcUw4eI1XOHFraJhPv5kDTFaPN1q9SmDPRjRxcAh3gHPt9
	4r2L/k1+Dommy8z5bDVHRBlDD/Ew3/yl0kJZoLQqmLvA51pvvs4tG4K2DjW+qleSw1FHcwn8VtH
	HyFNQ3P06CYIz7JMEY+D5QCvEsWP1+PuH7yJmDfQSn5MC5N9rg711MiWmJ6JKQGgTPZ2N1d27vA
	sa8bU5mu5SrCS7
X-Received: by 2002:a05:6102:c13:b0:7d2:edb9:f213 with SMTP id ada2fe7eead31-7dd5fb5c95dmr1305357137.24.1797521920064;
        Thu, 17 Dec 2026 07:38:40 -0800 (PST)
X-Received: by 2002:a05:6102:c13:b0:7d2:edb9:f213 with SMTP id ada2fe7eead31-7dd5fb5c95dmr1305349137.24.1797521919651;
        Thu, 17 Dec 2026 07:38:39 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm13608690f8f.58.2026.12.17.07.38.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:38:38 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:38:35 +0100
Subject: [PATCH] iommu/arm-smmu-qcom: apply the TLBIVAL workaround on Seca
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-seca-tlbival-v1-1-9400c86cda15@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPoBJGsC/y2N3YrCMBCFX6Xk2gQn7aS2LMu+h3iRTCY10J+1S
 UUR332j7s2B78D5zkMkXiMn0VcPsfI1prjMBWBXCTrbeWAZfWGh99qAhlYmJivz6OLVjpJDXaP
 HAzpCUSa/K4d4e+uOpw+vfNmKNX9K4WxiScs0xdxXM9+y/Deb137ilOz7s6++nHFUI7UNsW9C0
 2GHDTkfqKUAACa4wKSDU9B2RgMCGjXErO7Wb2oafpaU1GWz4+tNlfgWp+fzD2k5tbbxAAAA
X-Change-ID: 20261217-seca-tlbival-ef335d585bc5
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1501;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=j/OGyXzvgZWODI/lbUq5eo8CqyRGTp3xWogg2MD6xKI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAH96Rr43kROsFQB++z8iO31JQ6q2CpoygsXj
 /lS9mxAoYiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQB/QAKCRAFnS7L/zaE
 w1qyD/0SVlde1RqpRJga506i9eZg7u22UvwkL2R1Zw2omIjdh/1w9JWGkPA7+MFGR7xdZxKPdCm
 2VdF0m9cXhXVqPlQgbdIy8CSt+pCg4pT65il074cWRjPGnPSe7LTPRJzkM8wiwD6/nCDFK6MDbL
 Tg8EK1KA3hur8IUNi9tbgo6EZlZyE+Myn6rxJJg4vWq1qLIqpujy93CtxJWRsmhqDfwxK9IMWK6
 3kjNOiI9WjReIC/qO+yEQCZWkXhtAZqK25OCZp7plVNQm4SJQdtFoQinXKRccEbdqkrhTzSiD7H
 APcAj0Z1rjP3ADlb3BTle7z3jPduB7HAnzEnNkGL/o/IyZ57ZeG7MsbxkMfihyvPV1NEmk3BMEP
 R5izHP3HsPHQaqTNJqzZ7jd28B1lV1+SUxCC7l52lF99x73Q1VVp79pCk/7KOWho22YLl0/2Ra4
 /yjlmh6UI59xhc9rCIBPB3KHbB3E4ynUpioy8IkcGR6WpG76fN29NvHMQ5YiA8lxrz2Je2uBPl0
 KnKVZAlQdUNx6upq3C/NLKTPLSyWNdiOSvJPrsZrh/R30MgXBMEks1vYGxaqx2+zTbI+em+iHmg
 f1BWCQ2nBF05V0gqjpoDJvkK2W4eYTc8rcNjEfAhcJk1XhkOFeJgRkCXKMs7NHVHuWdSuNxSwpD
 qtJiANAzTi6cQ5g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: wjiZ4qcgqCtkvqDDwPe-6OsA08nJDIuZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfXy7Wq3ylWae3K
 u00kZDQYZ9u9qffpymVDemI170J33VQaYEZpYIdTn3XR6KfPWU/4vH67SHG4j36ruXwMQ9iG9Ej
 0kRcbGdSdOsQJgpsKVgEd+do1rb0Nuk=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b240200 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZpJayKKz_VCL80pxO8QA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX0Ka2fAkI94QL
 DrcFV6QOyPnC3s39yR0Z+Rv8A+pfoLy4HxEHh1E2DzFgWPE6bhFye1VgMVtXtuhL389lV5TM4wu
 vIvSB5a84+BFGYxLZTvIwDKIKx8M4LFi1JN3NtlaacYlR7WF2kBF0WMZYkjXnVM+u7G+/yhq9Mc
 zRN4S8efVeE4W8DSZ5F7seM88irTjx2VX2PrupNxg30dg98FKI9NhuDdR4P1TxAFLIBi6MzyAtD
 DJoWnsPnzRC6rUlAXhE+m9M60j8wyamFQnVrAq1wrUenrseVA+8nW31fswGhJaGifkKdHiuS+6w
 XsBrjiYBAdSMU2boREd6VbQ9SNNZIRRYKFH18NSRReiZImkezXXcICZZZzcPGOspBh7HA4kyccI
 /Tt6WBCYeFYQNIrEs9LZVAoaCaqrDMSi2vgXWcieRhKMB6yQf8qy2V4pRFHiigxTUEoi3qpF0jP
 RpcnKBzpEZEmTFDLl4Q==
X-Proofpoint-GUID: wjiZ4qcgqCtkvqDDwPe-6OsA08nJDIuZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_073842_172331_ECD4993D 
X-CRM114-Status: GOOD (  12.09  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Seca SMMU-500 is the same r2p4 revision as the one on Nord, which
needs the TLBIVAL granule workaround. Without it, unmapping a large
buffer leaves stale TLB entries behind.

Add Seca to the list of SoCs that need it.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
This change depends on the DT binding patch sent by Yadu:
  https://lore.kernel.org/all/b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com/
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5c37bdb881cb55e7187ba605b67c5..5cd18e2011b0169957fceddaa517919348c1b042 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -446,6 +446,7 @@ static const char * const qcom_smmu_500_tlbival_errata[] = {
 	"qcom,milos-smmu-500",
 	"qcom,nord-smmu-500",
 	"qcom,sdx75-smmu-500",
+	"qcom,seca-smmu-500",
 	"qcom,shikra-smmu-500",
 	"qcom,sm8550-smmu-500",
 	"qcom,sm8650-smmu-500",

---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261217-seca-tlbival-ef335d585bc5
prerequisite-message-id: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 0c65b3171a0b021e90c4e564867baeffe972de90

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


