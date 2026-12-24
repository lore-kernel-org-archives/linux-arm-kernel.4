Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99128606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 23:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gy3rsA3m;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgT6ulGI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVKXRdVp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=; b=Gy3rsA3mqITeCq
	8Ihb2ch/3Ap1dzba1tnfNi0YtkeSiS/hPfqOXpnAbLGClg0FZMfX8/K4if9c6SKjnd46w6m+CH/N/
	NZt8WZM35rQPPUJytZIYqnPNecVd5qQFjn7Uc8ulBaMXri36HEA5uaITA7HgDNOhtR/mEwIQsHtM3
	2Y9uVTzbOOywtALAUGgypyhbP3jHEv+vgE3mymnEzQwDZKD2N9X/LBFJeKEMF6wyNp3KZRYhKqAOd
	l2IwoIKI930tFmzRT0BKkY2MOIljUt652bkHmbinzVuUm00/gg30CvySlrltDGXyeJfMVMc8/UsC4
	9dm0ayzKNKFrFlVFcK4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsI3-0000000FmKD-3eoR;
	Thu, 24 Dec 2026 23:32:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHj-0000000Fm4c-0hq1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 23:31:50 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKlQVj1534933
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:31:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=; b=lgT6ulGI0N9m/VMz
	7S2R3Gp2IqwZtBCY/XDnZ+3Op2w1ZOm6SGYQawsryFN7X1RFpwSHGeqYwXVKWlAs
	cZMlw6Zc8uCEXeKqka6iScNyNkT4ubsBArnbORPctGFG4F7nIxL3ZVCGMBf6Oeen
	yC9dWB/fCdrXG4jE0z4tjC9i+yK17c2X8RIw5xwA5DJQ/MT8wwF9N9+QQQLPjYfN
	7xbdqQeRjFRRQlCuAaWboWZtAoK0MT4ok0kDakWjxoNQW7CnQDP7FuBWQQWUY0Ij
	UqlMtoluS4Tr8ZnDfpXTIcWkLGkIatLAXSQUhPCrxC249yWlvk4/eTvn7y9cxOaE
	wQkCmw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g00cme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:31:45 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953c4593936so642922285a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 15:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155105; x=1798759905; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
        b=HVKXRdVp4TKXuRDKENF3rE/j8cLcQetDjPrDAERkscIMXJnz3kQ8H6CUVO6ace5CSJ
         KK0lu0KQmmyyhuErW6hgcGX6fIFpBW9BgSHwdDQwGyC7V5ujdzwtuqpth20jAL52+t52
         Eozy2XNKm0n5JoAkoWaaktVwUtfRh5k1JFgfPH1TBVBPreW4wWDL86DmnCn0jQRjLz5k
         h7U/xm6ygIdKqsp36e3RVf9U/zv0ac7bX5HLz3hVcnXcvKWNjPTw0Uj55Ky0qWGzwYW/
         khKDG77jZIV8B24r480U1RTvjogcB1JpPS5NKd9KpH86JWBzN8Zk2SU3R9oKDK1trWag
         8xUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155105; x=1798759905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
        b=fjB8gNZreXXSaKGlJy2MEprxTkVzeuCp6CQQHFhXt4KV3x0gu5A08C6gl7yVPm2oG+
         0foz+v9DMSZjOFErHoGEofDBfqPYjetycY5rVk8PAp0i+8YL/iCNrZ4TFbHg4jq8Z3cR
         WXHL8GAr0cne42qGSLjnuCeaUQowhdCAwRINm2bIpFho7xVStoaJjanNUoe0CA9b6Jq9
         kAZ4FCALj5mHOXJXWm7hI3KajgFN4sqvsUSwwEltbykSoLKiYUq902HgPDmBM6vENUfm
         /mtZfU30y8SvHZWF0jQeq191FBBS3W8ydAin4Ul6TW6m5x8IiQkExLCCbSaXpdXP/9rU
         +cow==
X-Forwarded-Encrypted: i=1; AL+hErFv8mccMtN6jBxZMWI844bdDLIqZIpUTJ9tg3+Q/CzQWCWr85dvO7Y728QLPCEcQTKir8V63yQ2WMZSNsRp7AP9@lists.infradead.org
X-Gm-Message-State: AB4q+uFGI7k0ByUxp0o9HttaLDk3ubYRxlKDaK3t5Q5AtQnBugPDcEn+
	7IcBQOTtiZwo6CTWuUGwuDg9CdUiZVR+SKYOFd8ktthEifKR3rmnJg1YskH+SadTycZjskQAnKC
	2tjy2dAUZALiL/L2istjUDxtwWudR7CI3zcqW+N9M2YKfj8i6m22x1aY+HyR/N5M9RjxXDtUzyH
	XPcA==
X-Gm-Gg: AZFdTZdHXjF4FcRy0V/q9/dU2BMn4V4CJI25Z39x8j97xPXUmPr4w7vzkPz06wpYuqa
	QAd2jfWK8Y3kpm+fdtJuC4TOdMj5/YV7VIzl4Aq8X+hvfLx+S+CttjQlRdnTPntN9pwFPQA2xK2
	LWZt6IAsbpE5Ga+LKyvQBie7ovdERAbDN/TGoCIBlHDjDHhYEYtv0XB7a7T9xXkb9Cuet39/lKK
	zaQs3nV5dDd/2282iAJHoagbcz9fwPLyiDGz+5qNFcDqG5t3+OP3/GgE1CKF3iel6pF4RlntIug
	ih6O694LREoYUF+BCnwsXuzyBqxk7RxSOAvwbnaG1HWLo+at0mV6GPcSG2EpoYFluwNEqMZBU4E
	6r+R8RMa+2/WotUAhGzpgO8v0TbjBpPaaypnlvdTp1Jt5DNOjL4NCg9S6wkaGfsr48uv3DOpUl1
	xPJrcScswfeeOFy6qJT+IH281cXs6QdljW27W4TDT5GDUW1zd2K9vYmqLrRst5HTy7tO5v8GL8
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr1881223985a.18.1798155105215;
        Thu, 24 Dec 2026 15:31:45 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr1881220285a.18.1798155104671;
        Thu, 24 Dec 2026 15:31:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:09 +0200
Subject: [PATCH v3 6/6] iommu/msm: enable the clocks while probe programs
 the IOMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-fix-qcom-smmu-v3-6-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1619;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bbzb92wze6mkfru6hJk4IZtpzWGmX/Qt7eAU1Okq6N0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatFSddqBgd83dqfsT2iqdaPmCwkFmxdPfVQs
 OSb0+FQyieJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRQAKCRCLPIo+Aiko
 1ahGCACMlfiHWrjZ42LLMv/75IkSl+tXwY1XUIrJUIrPonzpq5qV1wo7B9f/UVU5tJxlXH+q95R
 kjL5L07jV6O7MiNAQRoHcEFb5rxjFmPyuR9MNJ7WmHccc6Y6HDWVpSQsbINF45uAmNAA5kGjRMX
 sgsdPgPgSkEgniCQRcdYXPmIfE9PsR7STSC0yurZckdyxKHsFNdGq+DVoyrBnURmevWZ0UABJdO
 o8Kgq7dxAiwwRhEaPpPyLPa72tKdKPvpq1MMOpc2sv5rrYOVMT5kRZu9bKqzHbYw7WiwR+yPkrz
 jNcuFQZnj+nGhInX8By7UmlF+3bKVSwKqRWvVwcNgKuwZjzZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX3bIetS0Pr3Hd
 x7wfFh/1jHD6lN7+DiCyeoG2V3GzeN6nP2V2RXdHZkmpxCRaR4UK1vbvlMSXOPbFzKD9HgZCgBV
 1SB0CRGBrQShdiBL7BPAfpt/FJupkpmYcbqXYPSoA6ANdQwtLMCvD+fJjDdsRhUlfBrRfa42JmJ
 NeOevOIwJ4HRqiqCe6BLg/cueTstRBbZObQXOSrLiwdwG913Vpw924VAxBu7Gk6Qda4lGxTTFdI
 9DR6vdlNhXI0XDPHt2AZV8Tc27EK1aUorsbbht+Fc1l+16CwqafYJsDn8iPRS5FkEfR5t3KrOUf
 JNSCmqI5tXI9a/aF0EoYGTqPdKCRtt9vY/IpPj2FsuI10Yb5fM1JO8zBpr463SBhG77D9j0MsV0
 TNiJsefBFwrrpynHK/ddsWB3hd/7XuNWvhoOYkkQNyeWGl1C/95PBWqBYb6QBOHhqN7jGX1xu2U
 rQobdoevYr7PbZVm4qw==
X-Proofpoint-GUID: a4Tft9olUSKcxy7iORm89F673JImTGzY
X-Proofpoint-ORIG-GUID: a4Tft9olUSKcxy7iORm89F673JImTGzY
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2dab61 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=cNpOhEZtgC5T2ox3zB0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX/lljC3enh9MM
 jmn+PKeVT97EXoCSo5kDYfGIwFRDjtBMFH3k43nHWEFxRzTAWKaK2SuJg4m1mfn5PuDUXXXPTpN
 MuGQu36WO52BigD3+0a/zVsN6ixs+mc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_153147_399830_4C1CA4AE 
X-CRM114-Status: GOOD (  15.57  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msm_iommu_probe() resets every context bank and runs a test translation
through context 0 to read back the PAR register, but by then it has only
prepared the IOMMU clocks, never enabled them. The register accesses
work only as long as the bootloader or another consumer happens to have
left the clocks running; with them gated the accesses fault or read back
garbage, and the bogus PAR value fails the probe.

The clocks used to be enabled around this sequence until the switch to
DT probing dropped the clk_prepare_enable() calls. Enable them for the
duration of the register setup, the same way the attach and map paths
do.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index dce9aa5475a6..1c7c0c3ac70e 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -824,6 +824,10 @@ static int msm_iommu_probe(struct platform_device *pdev)
 	}
 	iommu->ncb = val;
 
+	ret = __enable_clocks(iommu);
+	if (ret)
+		return dev_err_probe(iommu->dev, ret, "could not enable clocks\n");
+
 	msm_iommu_reset(iommu->base, iommu->ncb);
 	SET_M(iommu->base, 0, 1);
 	SET_PAR(iommu->base, 0, 0);
@@ -833,6 +837,8 @@ static int msm_iommu_probe(struct platform_device *pdev)
 	SET_V2PCFG(iommu->base, 0, 0);
 	SET_M(iommu->base, 0, 0);
 
+	__disable_clocks(iommu);
+
 	if (!par) {
 		pr_err("Invalid PAR value detected\n");
 		return -ENODEV;

-- 
2.47.3


