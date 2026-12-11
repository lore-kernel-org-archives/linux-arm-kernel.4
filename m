Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A17606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZR77utq/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Za0L/TqZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OmZX+v4r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=; b=ZR77utq/3c+O+l
	GK+hwoeQoh0dU/4xeavnDnbzaV8yMeKbtH+zY6ufSL0rqxWarDmwE5paAEZfganmCIgv1cb2GiY4Z
	1iCJWyiP8ZO/HwdupOLyIsKeXZv9+wfBhxEueNc509DN/pYsLY6p/Ml4x6NPTUtPIYJYHT5qQyw/k
	M/8eTJ0ROCiJYyOuTMYL04mrKoNVisiMoT05ONpFOqFB7uwv/qyZQ8rRwE7QRsaIJCcOu7yMQj8wB
	Ywt71GoAEbmt1x1uvDkHtfHnVpm5+44cJG6AxzsCcL74bk57X5e95W9Dcw1OupZ3i1tyXqpSaYdHn
	JNAO3HNx2sqrduvAW+Dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4gA-00000001WFc-2Sza;
	Fri, 11 Dec 2026 17:45:10 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4g8-00000001WCq-2NRb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:45:09 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuSOj418219
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:45:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=; b=Za0L/TqZw+odzi9h
	Nv2uUr9wBdsejd8TQAxOK5x2WqjUONCgziot8KGHHrmjLLX8L1UCkj53vE2WBPLd
	Ve83y9ZzT7GjhaUTOuEQJGN7o5aE8kMdfkr9WMES0mZBeTddCfO6xZ0poOxL+gna
	QTyQzl2sBlZh0uNTy6Bl8lz19gg7lbXzLwct6E/kInGtkc4cSEKAAs5Vh+p1/iTV
	OZCY4IwPLgtrzkw+YhFvY0a8Zwxx1F131XeZqhv4ARpCcSAVKIxUjva6O82uSfGi
	QbncsKKctrwmZFuYVOaXCVHT6H/DWDkf+qG+NupgaD3K7YAg8VdVVCFFFF4c3BuG
	1LktUA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdchru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:45:07 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso908322b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011106; x=1797615906; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=;
        b=OmZX+v4r5wH9ti/jYvch5LaIqpM3agon/fOsM9EQ2Uw5iTVcPn8m5cUlPaFaJTY+dy
         64vXmB8vRXSVZnZIy6d7RZjprTMRKzE+MFialdkzk8CgAMnQFiGVzC8td5LsnkIt0dP3
         SmXiy+iVCPTO12nuYn98wnZBaMm1p6Nd7At8zw6GC+MSeDrdM4JcQ7QP+rhE8pTwu/pQ
         ZnHwPYarFH0uThu9yo+NBYY3qFy1UDBqLWivxBsbeDWGd8sxB/XSABip1VPcRF6x7lWv
         /G+IE5lDVoiZsjgM8+KHofGZpIOsWvwmBtdUwtqHb7wzzRQlHCQ0ulV7AGKGwpgFKsYe
         66mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011106; x=1797615906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=;
        b=AAY5dnF6tJ0+mwWzCKmYtkSUBSGhrr7/XunAOkOHZ1c797qsnCR04RSdmmpaq/KLm/
         hkQxkzfIRurvTkhcucLeUGOID6q8VdfrlDHpkg8ic8EQ96ZId6UatbPzgDrzR2CL7JhL
         kR6qT9U7MAOnAzueG6E06pWtg4aCjjQwY4ZPfaVIrSM5fPhxPBoxaOVk0FTWmZiCIiyJ
         tcGk4sOw4r8mi/dmK95hld38bPazkklxCUZJGVqL7KgDsl1yM8Y4KLjKg1U/Jh9lFF12
         7ntkHgRcR9jOV/u9gnkJdn/IfwUfsfCVwQ7d85gBieTJdl7sx5f88fvoDTbM7+bayMOJ
         UVCQ==
X-Forwarded-Encrypted: i=1; AL+hErFukrXK52m8+NY2QPjrAtOFoa+SXFabDxj9JqlExN1g8fZjX11MjmJeV5ZfA5XKBQqWBg6uCBCuZpkLg4DC+2eR@lists.infradead.org
X-Gm-Message-State: AB4q+uGvWlTBvejmGFWzM0YwDb8qH4XKuA0nvQyaPA9KJazztghccbu/
	Pc+g4kUmkgVPBzA2geok2/QfZyaBoAnnxQWbBlAjMxrrsVK9ve/+k+VcDzhTxmWJ2BZLPGUT997
	JyDKJZbo+17xwGtcSzAhFBp+zWa5fekaAYU3jiuxWpmTNJdsCJarc8CPre+kW5f697aBiyu2qCI
	DYLQ==
X-Gm-Gg: AZFdTZfa1juspXW0Qdc59RW0+UoeZ9p7G16e2ZukUx1pwW+Bxx2VnSKLke5BsRYrprR
	PyY3FrIHUUC0WAY8/D/txUDKLHI4bIukIWh3SM+E8VrzeviEU7i+Rum7A5wXfg65rF0IVS6wU/S
	cBaajZwzZszJLtiso13Im5qlBcNSBoTDFDQY4d6md+mTWzcyoc3qn5uxLsI6GNrQGxZLlYXJ/P3
	imswc9eOkltZH++PWqvPTva9Hh20pv9tBb0tA2UOpJW01hlHmX35lKDonhphmxODOR1P31edlFj
	JqJJ6VCpJLCtDFD5SCayyJ0+3XZ32i1iOlMmQf9Vd2tIDs4/NnJOnWZoBuR2bHuEQ+BtIhW4QQ+
	hYg+1erG6qtSd3XN/R0R4Rwfsza2co9Fuen3mRiIBb3WAhorZc57rNH5ITN7esuO36yNVETrIN0
	8MYbMH3Q4=
X-Received: by 2002:a05:6a00:8c0f:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e7c1156fd7mr3532529b3a.0.1797011106131;
        Fri, 11 Dec 2026 09:45:06 -0800 (PST)
X-Received: by 2002:a05:6a00:8c0f:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e7c1156fd7mr3532483b3a.0.1797011105343;
        Fri, 11 Dec 2026 09:45:05 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:05 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:32 +0530
Subject: [PATCH v4 4/8] serial: qcom-geni: Use geni_se_set_rate() for
 source clock configuration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-4-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=4422;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=bkwkKvYTCa+dTX2+R4+Y3Ekt1OpKfigCi9LLYaFDkPk=;
 b=iZYvKcLTuF5knhqhP33RZToe1dJzBPMixqxIoJovEUoRN/hg/jaHL6QR5/HcVMfIyNjM22WqY
 8U/SrBXcRDyB4lsmvIlXwt6ex+WnYjpn5gDP3XawZsRuRCLaRlZ5k46
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-GUID: -poPEY7vyJLPRxDSQV8Bc3zMhmWf_lBy
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c36a3 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=_eeGUSGHzPgYkwSUgSAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: -poPEY7vyJLPRxDSQV8Bc3zMhmWf_lBy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX/R71EAs3ZfYS
 qQblbzK9U8ZmUnfrvrrEaMBC2SO9gHlwhjBlfmNItbgM1diuL7vkEDeeMhe9r4lVIz4IzWeL6uI
 NH1mLsf5rSDSbtcOMtcNKIV/DiaQxKhMLXiG1agNw+M33Z6EMAy5VG6Qa/uXXzhVh6lXi6kiJmz
 RlIoWw1CkF/MeAyXfLtv1PDYP26dYjzJzqTw1oK9pdHENDudQ5TtF2LX8ZrVORzoDWJVOeIEIlF
 S0RJcFjRmK3wn1v5YnVoHXxB32sdCQaMi0hxKTvEE/Yu3qXJhUNUGtxubRxmtp0Pdyz75XUo+F7
 kGfnqSwRatk7VCfA47EXf+odXudKkwhQX4Ia+BgYbZLIzPzkkfI3QfW35wiRaVUqscF7DGtITUf
 Wb9m/SNuxuopqfvG4aN3H4L2cI+g5JqUEl3IfFChUsULLIL1p131cZBa2CrXYJrTuGub/3RseuA
 3NuMgwhxX0CIuIztYoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX7OYttVTN9z3A
 pF/ZUAlsjQHRIlSNHUNJjjKwYI6ugO2LS4BFkuTJl95hx+nIemwCFdY1pBMDcRoQex+YOqUEFZ1
 Klql1h1vuzl7E1MFZg4tkzkHGdQYtjg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094508_735871_08F4C2E9 
X-CRM114-Status: GOOD (  17.91  )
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

On the SA8255P platform there is no Linux clock handler for the SE
source clock, so the driver has no way to compute the divider needed
for a requested baud rate. To work around this, firmware instead
exposes the SE HW supported source clock frequencies as OPPs on the
perf domain device.

geni_se_domain_attach() now populates clk_perf_tbl from
the performance-domain OPP table, allowing firmware-managed
platforms to use geni_se_clk_freq_match().

Call geni_serial_set_rate() unconditionally from
qcom_geni_serial_set_termios(), and use geni_se_set_rate() instead of
dev_pm_opp_set_rate() so clock programming is handled centrally by
the GENI core, independent of the underlying clock-control mechanism.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..88b64db0ce06 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -113,7 +113,6 @@ struct qcom_geni_device_data {
 	bool console;
 	enum geni_se_xfer_mode mode;
 	int (*resources_init)(struct geni_se *se);
-	int (*set_rate)(struct geni_se *se, unsigned long baud);
 	int (*power_on)(struct geni_se *se);
 	int (*power_off)(struct geni_se *se);
 };
@@ -1461,7 +1460,10 @@ static int geni_serial_set_rate(struct geni_se *se, unsigned long baud)
 
 	uport->uartclk = clk_rate;
 	port->clk_rate = clk_rate;
-	dev_pm_opp_set_rate(uport->dev, clk_rate);
+	ret = geni_se_set_rate(&port->se, clk_rate);
+	if (ret)
+		return ret;
+
 	ser_clk_cfg = SER_CLK_EN;
 	ser_clk_cfg |= clk_div << CLK_DIV_SHFT;
 
@@ -1499,7 +1501,7 @@ static void qcom_geni_serial_set_termios(struct uart_port *uport,
 	/* baud rate */
 	baud = uart_get_baud_rate(uport, termios, old, 300, 8000000);
 
-	ret = port->dev_data->set_rate(&port->se, baud);
+	ret = geni_serial_set_rate(&port->se, baud);
 	if (ret)
 		return;
 
@@ -2059,15 +2061,19 @@ static void qcom_geni_serial_remove(struct platform_device *pdev)
 static int __maybe_unused qcom_geni_serial_runtime_suspend(struct device *dev)
 {
 	struct qcom_geni_serial_port *port = dev_get_drvdata(dev);
+	int ret;
 
-	return port->dev_data->power_off ?
-	       port->dev_data->power_off(&port->se) : 0;
+	ret = port->dev_data->power_off ?
+	      port->dev_data->power_off(&port->se) : 0;
+	if (ret)
+		return ret;
+
+	return geni_se_set_rate(&port->se, 0);
 }
 
 static int __maybe_unused qcom_geni_serial_runtime_resume(struct device *dev)
 {
 	struct qcom_geni_serial_port *port = dev_get_drvdata(dev);
-	struct uart_port *uport = &port->uport;
 	int ret;
 
 	if (port->dev_data->power_on) {
@@ -2076,8 +2082,8 @@ static int __maybe_unused qcom_geni_serial_runtime_resume(struct device *dev)
 			return ret;
 	}
 
-	if (port->se.has_opp && port->clk_rate)
-		return dev_pm_opp_set_rate(uport->dev, port->clk_rate);
+	if (port->clk_rate)
+		return geni_se_set_rate(&port->se, port->clk_rate);
 
 	return 0;
 }
@@ -2160,7 +2166,6 @@ static const struct qcom_geni_device_data qcom_geni_console_data = {
 	.console = true,
 	.mode = GENI_SE_FIFO,
 	.resources_init = geni_se_resources_init,
-	.set_rate = geni_serial_set_rate,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
@@ -2169,7 +2174,6 @@ static const struct qcom_geni_device_data sa8255p_qcom_geni_console_data = {
 	.console = true,
 	.mode = GENI_SE_FIFO,
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_level,
 };
 #endif
 
@@ -2177,7 +2181,6 @@ static const struct qcom_geni_device_data qcom_geni_uart_data = {
 	.console = false,
 	.mode = GENI_SE_DMA,
 	.resources_init = geni_se_resources_init,
-	.set_rate = geni_serial_set_rate,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
@@ -2186,7 +2189,6 @@ static const struct qcom_geni_device_data sa8255p_qcom_geni_uart_data = {
 	.console = false,
 	.mode = GENI_SE_DMA,
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_level,
 };
 
 static const struct dev_pm_ops qcom_geni_serial_pm_ops = {

-- 
2.34.1


