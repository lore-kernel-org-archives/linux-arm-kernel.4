Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6044606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zwyuSt+l;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c4Rrw+Rc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4CZuYRv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=72chPXcc3zy6Jdcntz8rySXJCWgZJiDo7oxuJimUzG8=; b=zwyuSt+lMZYx3OEFxclfVOVzZ3
	Ke8Fd/wWkb4FafgzYXLaQHRzeuCHEGRz2LK03epmKvWsKiNejD7Uv9tKiYSfYJQtoRKuHWMXqF/3u
	NSWiecMuoPRMOVDcKOLY+56zFym3KZaPJu6eztezPKkqtPG2Odoh9k2tG6qbo5SzTGShHzAaYe940
	cLWJ7juIEI6rlSn6adNxxURM4KgfgK9QswwODGjY/Xl441pkMTX3uX47dMTCuUH+JeH1m206z4qgl
	pvsKYyKsFIeUZN1CzKnl3KDyn1x2WfcE0NxE2ryF2GFQM/CPFp3k1kxlYfHJxdxBtziLfaOCV2lMo
	LiFzMbVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAqw-0000000GkhB-3NIb;
	Thu, 17 Dec 2026 12:44:58 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAqu-0000000Gkgh-1vX3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:44:57 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQP892912881
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:44:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=72chPXcc3zy6Jdcntz8ryS
	XJCWgZJiDo7oxuJimUzG8=; b=c4Rrw+RcwnR2Y3/MhPLMZChmXIGllS0uIM93x0
	/e4aFRc4jq+OwAt4lO2KZVsUsINDgJQm/3QTq/ZLDoV3UnemP8OXUehSf2TGQCwU
	kgiit9WP9nhJDYkkClkmWZgPmnlOVCqlh61JGIe6LLvwA7AG6pEmmmB9USps4oux
	ephJu78mqKqe5mt2rF+ciKErfagoybhCuNcw+JB9QHYswGxmjfDTvWSAACWMnzZL
	+qdT8XCvo2Mcky960iJoXyOofcIgmblSmlo+oqh+/aP5/RFbrdph6k24IN2t/ayr
	220orzbe9x0wY4CojUNUeNcAEa6sf9pImMsj6Rmw2DPCvDvA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxm986-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:44:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so156255685a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797511495; x=1798116295; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=72chPXcc3zy6Jdcntz8rySXJCWgZJiDo7oxuJimUzG8=;
        b=S4CZuYRvEgtBcYO76y62O5cGv/6s5/y77iTrktQSXA711dKnnWbz8BoNIFULf6i8/z
         oZQLapskfJRPuAUyNb+eHW4OxhE2SMqK0b6ZH8cthhlh2+2F0YlC1UgDqhsgbsPeBY1Z
         OF8oJYD8HzYIUSQ6/uldntQWlYDXUiZqsUn0MGgrhELO4V9oPVp0mXQjfyRBm19POfmv
         xzOlP1Hh7ZLfFDnNRqd2mYZ/GnUHTX2PMDl6ITglXavYXjB6vHDj27o7IAhliu6B13bR
         +/Chl57CHR6bstYr8SBQdop+qr4TB0HcwWCQ8gmGeWXuN5sQBZdDcbDx8/n9yfw4STff
         XbAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511495; x=1798116295;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=72chPXcc3zy6Jdcntz8rySXJCWgZJiDo7oxuJimUzG8=;
        b=vgMDNfgJNCwuTR9EnNdYnz+RpZsOp+P6UWPiyyNr/reLPIh2LV1jkyEzESYfAsVi0y
         gCjl1ckMvl64NjpsHBH5J3FTuDHOeDiV9xYI/GokPWZvjZSUCeJ4lUYLoC7Kt12Wf4+P
         WS854PVdVDyw2dhTNIG2FLdsz6zD0fKK4DOnQ5jaRgIImX2KxojJ5Z8WVSM9XT1PBHgm
         LIvendPX6gBr8t3SubZ4ph5wDhvy9WOpOXSO1QrBJML+e70r9H4CnhQ3hiV2VWY1gdXk
         ECy2LymSK5Jl0Tk62bX9gdhWzhO58+865y+oO5Ow393+K9fbPyBVz3nKaqQ9TRFpithF
         j7sA==
X-Forwarded-Encrypted: i=1; AL+hErFdCQE6SbCZNJKWDf+iPkNMz63p7aQAgJH+E3rzwEsKWtoWhLrNuxhXWTyZ3cDd7TA3JM828YnnuWu9i1FQvppw@lists.infradead.org
X-Gm-Message-State: AB4q+uExQok/KG/7Ny8WxNeuh1Ga4YoHk4JQGfo7LcCLDltiqBTks0in
	afEd9vNZa5zxu4ZFwsNgz+Vl54h/EM6/BiU94N3viy/Fr7InNehqkq0FEAXSoOkoHVPy9+kAnzo
	sPFUK/QzJThF/ufS9ZPycjt800uRe3P5z/dpxJAdoSvEo2y0PWts4F/CS1QBHSkFMhg+xQkhflw
	Xc+A==
X-Gm-Gg: AZFdTZeLzchvzdljs3MnnQ/oRcdZskxUOsDuEO7cvEhFj6sDZrVx8BXLnMI14yFdDGl
	fIujN+gPzCIhnpvL2u5VFw2x7WixAzlSNjaiFxgGlL/FXiCDs5vF/666WnfvgcYNp9SNIKQSCMA
	3GRmQBWEKZDv2EvD6V6sVA0goOcCKqPvBfA2RznjF/jbtKsk8YngtLEstvZ9dpJ3f1xQPJWUfLH
	U7I1DaLNoIC0ZEvJpUHr4iXq/IjAAe8x3rJ9V+biG85Vf63uxEXwXnDJZ0GUqlr/9Y+h0s57Z2S
	pk2p0GgQf7Fr6qejudjzlzP9Gkl1z2V89sjBRNCU7OlWETz8V0HEwss0Vnu3GnNOiHmVKaUzBqL
	fBmgE+5nxajGQvOXmDM+KVGZo8+78mjf6cGhLJEqFJCCzxd3ubPXGjIN1Oqdk3KF5f88jwly0hl
	s1yaFkRSr/esS1NdRspJ0rENL0mwpkGP47TZgbwWXN0Iw1VfFGsX5+ryVic2XDr6bSXqe4t87U
X-Received: by 2002:a05:620a:a901:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-94f11c101eemr204032485a.45.1797511494661;
        Thu, 17 Dec 2026 04:44:54 -0800 (PST)
X-Received: by 2002:a05:620a:a901:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-94f11c101eemr204028485a.45.1797511494061;
        Thu, 17 Dec 2026 04:44:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56560647dsm101884e87.46.2026.12.17.04.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:44:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:44:46 +0200
Subject: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAD3ZI2sC/yXMwQqEIBRG4VeJu04YRQvmVaJFo792B8ZCmyEI3
 32slt/inIMyEiPTszko4ceZl1gh24bsPMUAwa6a1EN1UsleOHi7RM9BYPvoXVjZaddPysAYqtW
 a4Hm/jsN4O39fb9jt3FApf/20gM1zAAAA
X-Change-ID: 20261217-defconfig-etm4x-c164d7a25e55
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=989;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EnD/yq2a0TsP5MvFefDwxI3Yiw9t4yeoiIdNtw6hKnc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI9k/Fv51UJM9vhFCUKu8liC4d0oRhK/r2fj/S
 vFdjjyRw8aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPZPwAKCRCLPIo+Aiko
 1ev1B/0SHeW1W2lRWD3ogIZS2uBuzJ9ULuBq3b8Djd2IixaSgTxppB654F170rGIVOpJD2mFXzD
 zRq2rsjnD0sAoTTEJdkIGYBD4eWxMye76vc5ScXKCOgyavXmtq8rS8kbAgRer1jTmmd2TCUEakR
 VDKPm8ct87Y4LkCw1WbD+CK6Yka9vfkzj7wmZtLyU2vVdr4BJe9NB2mWTsIpCr9xA5OTQbY4T13
 viWQM/bk7SIY+zqxIVdJggwcqnQ7XHaTwzo2bTVe3oFOsnFKFVRTDlfVZXsvNt9VVpL4ZslFdJY
 CzCs3LASETdJoMhhC/kKGq3DReNHYNn6YaoZchtvdQSXlOfK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: qy8cgKMKYrxwt5lXuIyGTWe4N1XObUTG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfXzIs+7PUMG6cl
 dDMUml5xVGTLzpol6tUVUZudjRPYOOAx1omn4xocJAghHk8rPUZYAc4nQq3YRu7pvzntjTrNFKt
 P0wErepw6nNlXmj8K6GauoMxpnioDPo=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23d947 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=dWwH4XSSQewwzTm7diMA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfX5FkTUlU/KdaE
 TWm771dOgpHHJ4T124In29FAr9Q+RX/WaSYy2jOX4b7trtxUWZ46uKHSNpO14ZYD211De4LolEN
 ok00xJhUQ1YwcvSrqTEXeiUI6tJsheML4VgjIXg7Fxs0aLYAWpBtWwYW1RqsayGMIjLHUX9ZAVj
 2uI/9A//wkR3n7gKgQQmCXknNAof+J0oliEreBTqOGaUJ1ezm85IbOpJ7x3hNIdRehRZQMo6Rda
 X0uaaFsXRRrVzxfcy1o6a2LCfFnjQfsmVA1DwJs5feeLxehQKGcVzSrD2FauJi+Bty0DkqSFSRa
 RGKnP8O9RNQMm4cS6LhS0wkaKUWtwcOHhOaBfWuL8EG5vmPMQuhdw0q4+35GG+xtVpDVMUe+tw/
 dWwavTOGKpmvAaAeE+n8OKrw6pY/dbSZpBRA3CnnXijPUftp/1LSh90vw9kqhhiQYOhv/b2Btb4
 JAgfrXbVO19BeDXlZCA==
X-Proofpoint-ORIG-GUID: qy8cgKMKYrxwt5lXuIyGTWe4N1XObUTG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_044456_506422_D007039E 
X-CRM114-Status: GOOD (  11.89  )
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

The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
device trees, but defconfig doesn't build its driver, while it builds
the rest of CoreSight.

Enable it as a module, like the other CoreSight drivers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..ddd054bae0da 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1840,6 +1840,7 @@ CONFIG_CORESIGHT_LINK_AND_SINK_TMC=m
 CONFIG_CORESIGHT_CATU=m
 CONFIG_CORESIGHT_SINK_TPIU=m
 CONFIG_CORESIGHT_SINK_ETBV10=m
+CONFIG_CORESIGHT_SOURCE_ETM4X=m
 CONFIG_CORESIGHT_STM=m
 CONFIG_CORESIGHT_CPU_DEBUG=m
 CONFIG_CORESIGHT_CTI=m

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-defconfig-etm4x-c164d7a25e55

Best regards,
--  
With best wishes
Dmitry


