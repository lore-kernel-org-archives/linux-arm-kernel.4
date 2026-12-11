Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DB2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kpmSV4yb;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ooDWwqyC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hlKeA4uA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=; b=kpmSV4ybir3lpf
	teRbtpGlD6tLo09DmR1yz00MhzKh2ZMWmTqsmZJSA1QZoyYr+FlPd3mlX3O49Lv2SNdQFleqpzExz
	pHcfnKVNgDMwwU7j4r3d/woPCpb9SaJAoGFbt1hl1v9RWl9TRR5mmOMN8fNOy1oZQxFtXWrRsP1D+
	h70ZFz3ZJK4Ohamk118topu0XwoARex3D3De/S8Ylif4qHbR5qj8+vLqTV/JGgq4KA82Ng8IeHvty
	l/PvAmR8UPngJxISX6kdEOIYyxCPf8n9GHjRRgDnAqoEanFMQ1rI0N917OB5JofZXul1S5Nn1Tpwc
	P9xXxLRnP7hBT8h/inrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4gV-00000001WYb-1gPm;
	Fri, 11 Dec 2026 17:45:31 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4gR-00000001WVD-1a8z
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:45:28 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuLc2418057
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:45:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=; b=ooDWwqyC5zh2ox0d
	PsZWhcDyxCzDMyqUaTJJZlEz4/VQJWMbBlfpByo+l6aro0ehN4xJ4gIrUtiMtvmw
	iErNsuTQq5w0ic9zNg1wDDCFfbs9Xy6uO5x266VbwT3jPp5AgfWKAnH1aJFNIfeG
	OrOG46bx6ZtVSGCHbwk16sll1X5QqFlgAOBBz0Dvwp+ks6uUk+QfiVIvSsUkCb7p
	WVUbxPVegSZaLjYdQZDLYUA/0s3mZAQzhV93bijib7qYZ69j3VfTc9MHw5DFfqjx
	JiE0ZeAw4JXgEC5/lQOtVScU+7VO05z4aqUTAUXURxeOUNmv18EBRsJ+2hRgvnJx
	IiwozA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdchtb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:45:26 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e6cea06b1fso1074805b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011125; x=1797615925; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=;
        b=hlKeA4uAqqRMZyKA0BYij0cH+qpPOjLlOWDyUIoYqT5QyZupgRk7p53SzK0O/OHy6p
         /ECJjsEYZ8nyGONHSukmNbzOmHBB/mAUgSMq3qWQlFPFxiFui+e1IVzpQUwZYocsIM6H
         UpX7Syq2jfvo5ZoBvod5sslGhSGAywJ/1t2nvg6XNq2xMhdB+mRIJaZWT/w2FokOY4d9
         /YARCGrWKOuRuCvLuI8erWkHdIcN3X66CybUYTiV78zC95TAuQr6njmD2mMGmNB4j5Xu
         KkxsR8mUA3h7Jg4kFVQ7It7+Q5APd3y9F6uFkf8iKAd8YdlYdsomwct3EIxGq3+LS/hy
         UejA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011125; x=1797615925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=;
        b=rs+tA6tg6TP8spnfRbegayBiS3bVOQBcgLPQIkvISvexVeB9XzTu1yI/2FzdO5WCj3
         TMZlwbSP5mKo/ynYtzZOrlfMDv5jzwiCEvYA8qompcTj2GOQT9txSgEWdhblV3E4oyXF
         LjPF3QIe03oNYLXRaxIpFsz25BxrHLDPz6uUAApG7NbT/inC+nEfAFH7yJ4xtNyPomkx
         2vq3Q/lqWLWXwthY8Kq0U4Jgg3KDs7DGLnkigDJeHRbGNNyiTmDdhONcGpGXuCxpltvj
         iKN+Tu+UN49VcDzLYC0H86rn/8efNNU1IJR7r93IGJ4kvjCl38JUQFO0L0FoZ8X2eXEF
         PPUA==
X-Forwarded-Encrypted: i=1; AL+hErHdK89coIf261FPvVDDys5ha1AqeWZ/gN7JARZ8SuLZW1W72unUv4X7jQUpVlMHjMuiaAttRKv+DRZ7jETwUG/7@lists.infradead.org
X-Gm-Message-State: AB4q+uFfEEfDn9Q8TmwHKejDrb8r2a6fAR+CAwqxMVGvCbDIQQu8g8AH
	v5xhYRqrUwjr9c9Iw6ZWgG8723N7FIA/pUvOdzM/GELQ3yX6yq3rfAmwXLiDvwfKxbjHPpLqmat
	3n2FvbT/fCgbHmVOggN1fYEJCdEheRwStex7nE7NSKIDjm8FPB4MsqniJsR08Bz24U+ZrCu4IKs
	NPSA==
X-Gm-Gg: AZFdTZcre+ASp2ZrXL7Cl1LFUz1eXgiZ3yGeC/v4hbEgBhFi5xVIariJK59tMfPpGK7
	BfUvqQ4m70NK9P+aJPIkAB8wkg0BUYOGQvbm/NZG35tFbfxC5WJwUFDDnG1QfIsCRAAjS8CYzC6
	fnTkn1sediux5iDWKSiCcKg5Qp+SJVad1McwmJFuclBzbZJWcYiv02EPeoNUCdUiwQyGKHQkJ/n
	IUa/CfamEfxaqxX0pNc0qw1Kk8+ykZugvJjx235hW5ljo3WQ6uKay5CNZId37GMk3A+YQgFc+FV
	uqPmtCXHrwUz44HaTD/ypzm3ljkGCNUUGrn5qKXj7QJxoCdou77r5QzuKVRaO5bR67mNdMQTMbw
	DCWgYTpqwVzcL46TVUMPQkNVg6Sm8/8mJx213FwOLSJT66arAF1ux3yCFD1JCWE0kowJH0B/Cjl
	QdX7ZcW4g=
X-Received: by 2002:a05:6a00:1bce:b0:8e2:1e8e:26de with SMTP id d2e1a72fcca58-8e7c1c24401mr3292669b3a.6.1797011124779;
        Fri, 11 Dec 2026 09:45:24 -0800 (PST)
X-Received: by 2002:a05:6a00:1bce:b0:8e2:1e8e:26de with SMTP id d2e1a72fcca58-8e7c1c24401mr3292617b3a.6.1797011123968;
        Fri, 11 Dec 2026 09:45:23 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:23 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:35 +0530
Subject: [PATCH v4 7/8] i2c: qcom-geni: Use common GENI resource
 initialization helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-7-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3039;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=6ZBFUNlWgzCa63TL8+zeT8z4TeFv8X1mTsmZiE6WDnc=;
 b=GQPjTsVTIVv7zP1wRecP/UWndDwUSdssfgv0yCnaysxGtmH3kgAAuCSqOqmE4glDOhuORQRhd
 vJAYI+jOOhKCtiG3I6NRFhqaRPVqD51HtyIWOEmB0XtgS7lCKfBJDdp
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-GUID: tP6mP3aNB6Z6YPkM9q5-_TiTc-_bxCu2
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c36b6 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=FF1tyFs_GJ8PAB6o4BcA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: tP6mP3aNB6Z6YPkM9q5-_TiTc-_bxCu2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX3ArNkO52MxjN
 yyrObRgWnEKPbZvFMXoewJMefdhORSpTD02euGx4XcgJX+vCxgpqqEAU5Tt1kMf1cIqD7N2GGB6
 cCCNQjlqOmG1EJqCnbTa9tpCWgK2KPf8Yd4Z0jkSCHOMPAZKRXUX8PZHzMcbXQl0+QiBP710RiV
 pqO0RA8NzOKaUPz/GiKb+XajlsBXKVaFonYyE9zHjoZOoRIKpb8bW5ZsEqkiiIAbs7uLWGTzjvi
 SozLXd50Nc0wJc6mXc/a0GepNQDrapnfm7imTu+QpGCzdBfgnKSNPPG2m3nngti0Ot29auFAp7n
 b7pfdlLJ4NiSr/4lNVLCMrJ8aLwlfC3MtgahbQa2nhgmDOUNROn/jdTTsJVSMBIJeenGRfVTc+F
 aEGIQZ+Gzm7zPdkEcYru9KgYjEOnZjMAG81E8mnLTal8Bu0qHzoFrFDt1fRoD8N5VqRXp4V0jnQ
 ZHruLHitcP44BKZVsgw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXyivtW2NI8N8u
 Hu6HfeqC2IILuX99hK/FRlJPYfdDwCH7SKhYDJ0MtmAXzdA0NRqcFBotegCLGi3SAciaGwq/vVO
 6MtlRyztzAOt3bs2jCi+XN69VfH4Bls=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094527_553134_75799DA5 
X-CRM114-Status: GOOD (  17.32  )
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

The driver implements a custom resources_init() callback for clock
frequency validation and bandwidth vote programming. Neither operation is
required for resource initialization itself.

Move clock frequency validation to probe and program the ICC bandwidth vote
from qcom_geni_i2c_conf(), where the bus frequency is configured. This
allows the driver to use geni_se_resources_init() directly and removes the
I2C-specific resource initialization wrapper.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-geni.c | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
index e678507438ef..63a97fac757c 100644
--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -275,7 +275,9 @@ static int qcom_geni_i2c_conf(struct geni_se *se, unsigned long freq)
 	trace_geni_i2c_bus_setup(gi2c->se.dev, gi2c->clk_freq_out,
 				 itr->clk_div, itr->t_high_cnt,
 				 itr->t_low_cnt, itr->t_cycle_cnt);
-	return 0;
+
+	return geni_icc_set_bw_ab(&gi2c->se, GENI_DEFAULT_BW, GENI_DEFAULT_BW,
+				  Bps_to_icc(gi2c->clk_freq_out));
 }
 
 static void geni_i2c_err_misc(struct geni_i2c_dev *gi2c)
@@ -1171,22 +1173,6 @@ static int geni_i2c_init(struct geni_i2c_dev *gi2c)
 	return ret;
 }
 
-static int geni_i2c_resources_init(struct geni_se *se)
-{
-	struct geni_i2c_dev *gi2c = dev_get_drvdata(se->dev);
-	int ret;
-
-	ret = geni_se_resources_init(&gi2c->se);
-	if (ret)
-		return ret;
-
-	ret = geni_i2c_clk_map_idx(gi2c);
-	if (ret)
-		return ret;
-
-	return geni_icc_set_bw_ab(&gi2c->se, GENI_DEFAULT_BW, GENI_DEFAULT_BW,
-				  Bps_to_icc(gi2c->clk_freq_out));
-}
 
 static int geni_i2c_probe(struct platform_device *pdev)
 {
@@ -1255,6 +1241,11 @@ static int geni_i2c_probe(struct platform_device *pdev)
 	if (ret < 0)
 		return ret;
 
+	ret = geni_i2c_clk_map_idx(gi2c);
+	if (ret)
+		return dev_err_probe(gi2c->se.dev, ret, "Invalid clk frequency %d Hz\n",
+				     gi2c->clk_freq_out);
+
 	ret = i2c_add_adapter(&gi2c->adap);
 	if (ret) {
 		release_gpi_dma(gi2c);
@@ -1357,7 +1348,7 @@ static const struct dev_pm_ops geni_i2c_pm_ops = {
 };
 
 static const struct geni_i2c_desc geni_i2c = {
-	.resources_init = geni_i2c_resources_init,
+	.resources_init = geni_se_resources_init,
 	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
@@ -1366,7 +1357,7 @@ static const struct geni_i2c_desc geni_i2c = {
 static const struct geni_i2c_desc i2c_master_hub = {
 	.no_dma_support = true,
 	.tx_fifo_depth = 16,
-	.resources_init = geni_i2c_resources_init,
+	.resources_init = geni_se_resources_init,
 	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,

-- 
2.34.1


