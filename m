Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5DB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ThC8RscU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T8xwpIpS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUAx8Fqc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=; b=ThC8RscUPgOB7S
	RonKAfjqnhf4LI1GoBi80rJDOVtB8LWNQazPmUhUwlvtXukvfx/VT1uQTkFEAMIMt/IH64B7+JBDS
	EmZdads2hZsHz72KQCyclX7J4nh4I8+DKZ9eB7+siYmqiUMpH8ijkUJv6HqVbhvhTOK4NxuDX4Mic
	8dylT1TImQ8Ah24EA7nZV9Q3B4OoB9e8YLlNHC4vp0nWHh8e57rKyiLH3iCxQiRFyIR7Z1cABvXLY
	hE23tVgzOX4OGiZ8TsgBJ5xXESmaVfzQ7keyM5VMtDH5h8P6bNqrV12rwS7pHNiv0Vf55s+kAY7Jp
	9kJGfNEhU6D6L4FtEQ+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4gP-00000001WU1-3jkf;
	Fri, 11 Dec 2026 17:45:25 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4gJ-00000001WOf-1z8j
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:45:21 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuTYo297937
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:45:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=; b=T8xwpIpSgoe1Y029
	gZv24YurarmLhk+SVvpi/4pgmVAA4D2rwTyNRey7RwfvsRnoey9OjPGUB8RZF5Kj
	Aa/ZG52BScHHNA7rYNJzEu2FSLn+39mAJ/bI4i1JbWKPL7dXN3MdGv2+Ap8A05C6
	oBFB70Vcui9yqzNW7OnxM7JzE6uRzSkAPR9An8PhlZRi7eZ27RqMu+gDC+r91CyG
	Hybv1FtZgelKZDiyuUVPwvqvSu9XaaTmQyhxkEwC4KSt2iq7gStBMJY1wJcphDaG
	6mysSDc1+QlgJyp0gQxV4fCN/eY5/tJpg21T+6N5IjYXQoDE7svnSlO6M5Bjq8oR
	2zintQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbs4s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:45:19 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so1176197b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011118; x=1797615918; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=;
        b=VUAx8FqcwfUbhYPBK+BZzSlawFNuz7hhbKHEsUaRBCfW1RyeAV5YPJsdKCs4W0ECeG
         FQ/IpLZtGoCI1iF1wH+UeqE2Qj4Z6+dwTdndEtQhQUnUQ12Uap0e+naJ+EJQuTyTsMW5
         uuXz6eOD+tuzWHKyjkIpLzTI0toqHNNwSxykQjBCdgUfybqfKUnewflKXRvR1li1j8J4
         PXCKsLAbiPWNbbzRdFuBYxVvidSjyXKh985shMqROrt7IvUTTu4NEAAPxRxdLEm/SaCK
         AP+XrRPfNm45DPgjkf5Yjk7XrvRLZHaqZhhf1Za7T+r0xFBT3kQ6hMXONLKBodu8NyDS
         uhPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011118; x=1797615918;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=;
        b=tZTQ+NqYjCjhIs4Ubyn5LSOOFqFCaHlMlsopWkWzWp8shZUYLcgXE3cdMCkdBi45ow
         uqzhZPx78YbwKQRCAgnZtVWwJEUWhMsnMC+uSajsh4MK5vA+2UZ7i4mcstmIR4oAKh2A
         3X32iqLv+Xwxx8TYSwkUebs8m5PiOQhQDklczMJGZTBTobwj6B5KZz6gguhhbdLaI4iH
         vU3f8KxxZEoTPr1ABSNhBACNDQQVQING23lJqsl3BQGfEMsuf7a6IIqEOklOzJ3DoZmO
         crWZtxKd44WEBvglTmxT9K1I9d/8k0DxMKTT1hR/3nXo+hn3HAd+x1nqzAqt9BDNg8CL
         LWsw==
X-Forwarded-Encrypted: i=1; AL+hErH3v1b57eMyeK7BlaRKDK+sOVY+IpG2Y2LyrA/ETCPZZYH460h3fUWTqQeWZh7Uefq7D7pJNbBscGMToE4RV7k+@lists.infradead.org
X-Gm-Message-State: AB4q+uH2YPvyuXhWiRbhix/21NePObImhBm37vWPgmEnu1xSCrPVYh3s
	zZ8AoL2j8Z/C9rJHBRe2Arkf9xl2R8y9T5JqrHvGgJvDnX9BKZReV458gaG05OOCoCL0TWMv1Kt
	7BbfoDq89PW99pjTt55jlfgfn3pbG5epEjGnnp38AS+HipcjxP5EeSIKV8sZxRYZ7CKtlXB6gaX
	T7BA==
X-Gm-Gg: AZFdTZfGvDnE4W0LYHQVfqFQVak5JtxFR09w33rIwiyD88FnyI1r91N8HbYCj+z7E8D
	3LB9nJ6W59cj6twWZHWZc553D5NjJqLF+wX9C+ys0XRvsPKoMhlM/Z73+DnV8862/x97e+2EZK8
	h5SVQvCTE7OAqKiCD+TeFSr1TeyQdcPPDzxXpi/iownX5d1ml2hueEWyTcy49mLr1ipk8bvlA15
	GzgNmeicbjmCvzy7ii4BSbl5Tgj5Tew11dWwMQ1YPBj5I0fEX/W89l6VP9XH4gPjh6G66GLa/U5
	iYsr6xQJ4XViOZpn2BOj1s0cx9Ghe3IcRYkjhuzIB7C7KdSA7DkMzDPyHyfNFvl4vzidNgxV4Kl
	xWheF+gDwO/0CLgiVoOqqWQWRc30DHm4LEDlQYtl/oxDQVy8PBz4XD/xs4VbGIfPLYp4gsAtaFt
	07+i+dMEo=
X-Received: by 2002:a05:6a00:1d92:b0:8e1:2adb:6357 with SMTP id d2e1a72fcca58-8e7c8a5609emr3349422b3a.46.1797011118419;
        Fri, 11 Dec 2026 09:45:18 -0800 (PST)
X-Received: by 2002:a05:6a00:1d92:b0:8e1:2adb:6357 with SMTP id d2e1a72fcca58-8e7c8a5609emr3349374b3a.46.1797011117708;
        Fri, 11 Dec 2026 09:45:17 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:17 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:34 +0530
Subject: [PATCH v4 6/8] i2c: qcom-geni: Vote for SE clock rate using OPP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-6-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3052;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=12O4bJJdw0yPtXKMd4F/BrDpuN7GyWFI3kOdbRjW0o8=;
 b=hE4wqIlJWB9dQGlOpRRZf0HlZuBXBuU/stmr97nYjya9YwZLR8sdw7xfLYGKeeBKDqI5mkZts
 uXifqLB/64sAGlS+tGes2mLyzPfkrbno8K3a/l/WallGUPuwsS7Khir
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-ORIG-GUID: nMApQ3mBVzkBpn4vHKnJbCCmgFcZLns-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX0KP+N7DWmT1R
 YabSW1QiCDVtHbwSOdsghAzEBGSfAZKHIWEZD2YTFpDwIWrMe9g4I3aGF4o3FkRyelhPxIDuiE7
 4x5g3Yw+EBQkTcgPiTQVSjh/YcYZrvpzXimYOttiKQ4gc7aJxPNcDZBd60AImx0S800TTc/hERB
 5MXGArD/WKeHaZkhGrQEKpZ/GrLqsc3fSWJMeA9080xyh3qAYO20fvItSZrhK0dAz4cR8pPO2fp
 WWs2RaZyq3lCL5S0WWy8LNUCe7s4vlIFOa+BV4HeppBFn6Daad8EZXw8KTnJ3iOPZohLLbpIysU
 00y6/Mxz5mDkX47djqEWaC2flVm/rGfxPnee1N6CCktoO77PM2dy4xw3WEUppeIHRR0kK/QltiP
 J3CsHqhz3R44xGYS/EYbgUE28ijlGOwb6L8qLkbKWfAsAPs87w90mdHHC3kvsGQCfyufJGOY9FF
 rjvfsXBgxvyPNlfQC4w==
X-Proofpoint-GUID: nMApQ3mBVzkBpn4vHKnJbCCmgFcZLns-
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c36af cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=naqKnnrhZPCzqLgBruQA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX+PECwmJLiQxx
 +MXOq/dV5J6P9FA4cPYjc/d7AXZ42k9AJod0nxTY0LBHqyXmyDkx3mNS9OtV7CbjklqWEiffBlv
 8gNyW0GgZIwz7N1K3M+iH5VwKnC0SAs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094519_543016_A1A26F2F 
X-CRM114-Status: GOOD (  19.66  )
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

The GENI I2C driver selects a source clock based on the requested bus
frequency and programs the corresponding clock selector. However, it
does not request the selected source clock rate when OPP-based clock
scaling is used.

Store the matched source clock frequency and vote for it through
dev_pm_opp_set_rate() before programming the clock selector. Also remove
and restore the vote during runtime suspend and resume.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-geni.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
index 6779719bbefa..e678507438ef 100644
--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -16,6 +16,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/soc/qcom/geni-se.h>
 #include <linux/spinlock.h>
@@ -136,6 +137,7 @@ struct geni_i2c_dev {
 	u32 clk_freq_out;
 	const struct geni_i2c_clk_fld *clk_fld;
 	u32 clk_idx;
+	unsigned long src_freq;
 	void *dma_buf;
 	size_t xfer_len;
 	dma_addr_t dma_addr;
@@ -206,7 +208,7 @@ static const struct geni_i2c_clk_fld geni_i2c_clk_map_32mhz[] = {
 static int geni_i2c_clk_map_idx(struct geni_i2c_dev *gi2c)
 {
 	const struct geni_i2c_clk_fld *itr;
-	unsigned long req_freq, res_freq;
+	unsigned long req_freq;
 	int ret;
 
 	/*
@@ -223,14 +225,14 @@ static int geni_i2c_clk_map_idx(struct geni_i2c_dev *gi2c)
 	}
 
 	ret = geni_se_clk_freq_match(&gi2c->se, req_freq, &gi2c->clk_idx,
-				     &res_freq, true);
+				     &gi2c->src_freq, true);
 	if (ret)
 		return dev_err_probe(gi2c->se.dev, ret,
 				     "Failed to find SE source clock %lu Hz\n",
 				     req_freq);
-	if (res_freq != req_freq) {
+	if (gi2c->src_freq != req_freq) {
 		dev_err(gi2c->se.dev, "Unsupported SE source clock %lu Hz\n",
-			res_freq);
+			gi2c->src_freq);
 		return -EINVAL;
 	}
 
@@ -255,6 +257,11 @@ static int qcom_geni_i2c_conf(struct geni_se *se, unsigned long freq)
 	struct geni_i2c_dev *gi2c = dev_get_drvdata(se->dev);
 	const struct geni_i2c_clk_fld *itr = gi2c->clk_fld;
 	u32 val;
+	int ret;
+
+	ret = dev_pm_opp_set_rate(se->dev, gi2c->src_freq);
+	if (ret)
+		return ret;
 
 	writel_relaxed(gi2c->clk_idx, gi2c->se.base + SE_GENI_CLK_SEL);
 
@@ -1290,7 +1297,7 @@ static int geni_i2c_runtime_suspend(struct device *dev)
 		}
 	}
 
-	return 0;
+	return dev_pm_opp_set_rate(dev, 0);
 }
 
 static int geni_i2c_runtime_resume(struct device *dev)
@@ -1304,6 +1311,12 @@ static int geni_i2c_runtime_resume(struct device *dev)
 			return ret;
 	}
 
+	if (gi2c->src_freq) {
+		ret = dev_pm_opp_set_rate(dev, gi2c->src_freq);
+		if (ret)
+			return ret;
+	}
+
 	enable_irq(gi2c->irq);
 
 	return 0;

-- 
2.34.1


