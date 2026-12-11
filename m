Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE95606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2z7fMiX2;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HuycsI8P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMehnb0Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=; b=2z7fMiX22IjGzO
	CTq6puFO1NPjuHx34Snf3XRPcQc8WPKxfVLAv4BVksiILgEYh8eWgOiuvcEASAWGHyDnpRervfUv6
	X5aWG0cx4lNYWtVBWhH5RgfwGyHE357q0rhiJBb07Kmzg/vHHEiuDCEYjYnZhq6CV/EV8HIMmVJ+u
	6xUkhog4cxuzF+dK9HFjwSVQR3ivNdBgE33E5e+3HXoj8abDAGr8BN5Nv2fF0+i7IWvSFJmJ7x8aF
	Hq9DpFTxVO9FChdZdYAqL4mtPLGyCuSY8JFF2hC9i3rF/9r4dJM4X/ZyrgTdPWpIsb4FdcvfN2vHb
	RbTEmDdDcvu/TZ/xRP8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4gH-00000001WMw-37tO;
	Fri, 11 Dec 2026 17:45:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4gE-00000001WJR-3Sf6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:45:16 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4XhL2013897
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=; b=HuycsI8Pf3xBWJxH
	ha+CNtBGs+U8FX7wEqFYpe+AMRWxgqTNBw8HjcqlPw0J5ONpKQ2auhHdpiuVj/0O
	T60p6Mxib1/Rj5bSUTTwLGt8jbzjdFLI7UqkV5k3BaEqrXZJdfZx3e7nIgNSgNqm
	yyVn8vZt8nBb1V3YOEic4/O6KPiZmCAwF6y/4Rf3naRnnl0nHEZGLv/xlyo9vjBw
	4xx9G1QwHIiukn5gLdObcYHkILosXzK9lN0Ss5GggSkDR/tespz4rhiD2mNo5Tfh
	K9xXcVZqWpjGkKtIJtnC2hkq72TgGd1v22TZb+jmKrGMb/vVWfgGzfGpR0668hGT
	ZHgOsA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nr66u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:45:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3cce972adso1240258b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011112; x=1797615912; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=;
        b=aMehnb0Z9fe+4MktYHD/yPpvtxli0/tZtq4Tx4oHUdPFyp+h15/H/qODBJc4G+lXoa
         6eD87HYf3/peP3cPlxg1xfwZcpHAvFzC4MRoCJJ7imx6/CtXTgVdiqnsdYmtDqnKL1Jh
         XVX5pNhOK4op5bFRinbEptC6oiwphfOx3hvwO8hBLZQ1Rmx2A+qXlCkx5nR/SjuOSVv0
         rCz36bzuxHOZG7QJfRUjWJ3m7+K00DaCXZ4ViflH1M/tnYDlHNshSQuHgL1QbnntaPmW
         wdsMnYDGr2eljd9GTVajS5Nk2SpRpX+lxWPL1KUJRYO18jQIILFtedAOLShTeuU9dzx4
         KFNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011112; x=1797615912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=;
        b=gJiJlad6mUOw6+lhhgW9EXHce7/xXjE0KNNIdZU3n+5Ko7LNwXYxfZCSRL8GeTtcOU
         5d+lo4a18p/Cp1zQ0dI997eYtHXzAyEShoIXKKM6Xq5tPSPCdKRDzJslufDIzWAWCEyn
         CyJqWvFvbr/sHWqIHymAfIW4yIm5CkQ62POSInrzTZ5wcOZs/ATzOF5r0kPPReR/fibp
         2Yggd2N4KmD91SXBY+r12GC8pPYXfYLZO5x9yzUv4aZTWMp1qcXigoM0jbVxtIRkaLqk
         s0PQIPzSG5JnAy1J8fuksGzRaZhaNdgzMW2tU0Vic0TzcGrBqa2LBZ8wbEJ1d9ig/1iF
         8F4A==
X-Forwarded-Encrypted: i=1; AL+hErFKH+tJZ5apzXsfXpz5sNhxyK84jP8fh9AOMH0jsi6bq0NjKlDSHlErZuvO2TW2aWluLLS8ixWEdDwuYs0Ma06+@lists.infradead.org
X-Gm-Message-State: AB4q+uG/nLdV52wKzw/RYM6msOqQc+HMKRyRY7Oh5MI0a5oj8HdITMEm
	yOBEcRfnqQqdfqATU79p7+pZhAAcN56vgF3dZTh4uaUDvldtirKiRR2nfEUAbYnLqiBO/VfAY+A
	BC4yyfoEBNovL8MYAzyNZFvtD+dhXriOEixjtUj7AucU9EWh2UVGiPSAVwBQHrVhE/QrBVOzEjf
	Y1Kg==
X-Gm-Gg: AZFdTZdp+fm/hti6qI3umpYF/knuYAumkH7iMpUI1ZwCQlFA4ncBgvgHslcdoA8f33g
	MtT9eVRfY8s+3ibVo2SntQ1/CYQwrhHc3jNnYAcxkT4IrEifUkMA5ETx8rXMRnhUYYDXUxckmfE
	IoiIU8eeUrYL2gVnpw8GoituxZv86UxmkjVeYB4HgjR5T29hk0lTGl+hSvQExcE3YzuUU2OeLW2
	HoJOcyRsVcHMpvD8donLePmsRcZaT/++OlHBG1LfzcdEPjh9PLbJ189AYHnIMaBnX8R3OAIUMlU
	PL+FHVQCf1FkK/IkUypNboR1pNnxYYAj35zM8neXeSk6d3ciexw+j2/c2u75swdflRxUCoPqj/D
	PRVGIT7ei2hcaoIefry86NW2Ye1NLE6KXWQNud3Ej4LBdbkAjMyRvD/8NBiMZJW0WcNlQO4JPen
	O78df5fxU=
X-Received: by 2002:a05:6a00:39a3:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8e7c469c2a3mr3456148b3a.6.1797011112135;
        Fri, 11 Dec 2026 09:45:12 -0800 (PST)
X-Received: by 2002:a05:6a00:39a3:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8e7c469c2a3mr3456118b3a.6.1797011111548;
        Fri, 11 Dec 2026 09:45:11 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:11 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:33 +0530
Subject: [PATCH v4 5/8] spi: qcom-geni: Use geni_se_set_rate() for setting
 source clock frequency
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-5-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3817;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=JpKjngGfYUvqJpPghdrgR9KC884PF1opbL6Kf96wPf0=;
 b=Y2QX4GofCBwXBdDa8US+twDlc5yOgKH+foIv6QDi9F9X60hNqgtROKNoqpw4+y+9u6OAJLKL1
 fjDsDnenriwD4awN7XkQjkmTs3tTVwMvqXL41VwJrbTHJJx2iiXlYER
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX0ago9M6cst35
 Eu/JykFVxhfMNCGWCibhCmMJ17oXLkZJdnCF+dE42Pzkx/92hgZz8lVg8NImJ1UTl6aXOYZT70x
 dAP2rY3SZ0AvDCuH7HiYmAk6kFgAV+4=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c36a9 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=V8jFpX-JU2fdHFI84kkA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: rje6mM-Ao5ykE-OCWBafPW_DmOB5lsCh
X-Proofpoint-ORIG-GUID: rje6mM-Ao5ykE-OCWBafPW_DmOB5lsCh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX727mwC5HhGhT
 HlUsJspNgZv9xqMpN5d0v6qm++teA/urRtIxWACj26f3YDyNwGXYAWN3W9peV5L0TPan2Bf5mz2
 59ATL44NWu+0V6OYwkyadY5B7CkHcftd27YgAfUnbi9D585IiPAheWLgUlR7Fl2yyGmIJ2AE/E8
 KRNuZFnrLirhdq10uBxSaiAoolaBixtL4wGxdsHpFqf8oLDiFZzW4cOGzyjRLr0IivbYROBQaKz
 ew6s9uXbD8qZxC4jncQYRFdNGg5iUFmZ5r/qV1QL3mcJ0cVedBJImABl8AY65EqIKfNuNAjhQCt
 B/Q1sRB+KPpikxfFAw5OBjtdfuVHEh+EYIqUlGlaR1r9Y+riyKu1hn+w5PYwK0iWL5h4U58+9tM
 08/PdAwn6cksMKdTeYIrSdyyre5Vkbs+MU2vWayTaSlv/CVtAIeU7IMzUpC0qtdnHge2EaYBqv/
 GEjZI/5rDyQwkwjwspA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094515_006476_63BDDA5C 
X-CRM114-Status: GOOD (  17.84  )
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
source clock, so the driver has no way to look up the source clock
index and divider needed to fill the GSI CONFIG0 TRE for a requested
transfer frequency. To work around this, firmware instead exposes the
SE HW supported source clock frequencies as OPPs on the perf domain
device.

geni_se_domain_attach() now populates clk_perf_tbl from
the performance-domain OPP table, allowing firmware-managed
platforms to use geni_se_clk_freq_match().

Use geni_se_set_rate() instead of dev_pm_opp_set_rate()
so clock programming is handled centrally by the GENI core,
independent of the underlying clock-control mechanism.

Acked-by: Mark Brown <broonie@kernel.org>
Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/spi/spi-geni-qcom.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
index 6dcaa31b3304..66885cfc6e27 100644
--- a/drivers/spi/spi-geni-qcom.c
+++ b/drivers/spi/spi-geni-qcom.c
@@ -17,7 +17,6 @@
 #include <linux/module.h>
 #include <linux/panic_notifier.h>
 #include <linux/platform_device.h>
-#include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/geni-se.h>
@@ -84,7 +83,6 @@
 
 struct geni_spi_desc {
 	int (*resources_init)(struct geni_se *se);
-	int (*set_rate)(struct geni_se *se, unsigned long clk_freq);
 	int (*power_on)(struct geni_se *se);
 	int (*power_off)(struct geni_se *se);
 };
@@ -154,9 +152,9 @@ static int get_spi_clk_cfg(unsigned int speed_hz,
 
 	dev_dbg(mas->dev, "req %u=>%u sclk %lu, idx %d, div %d\n", speed_hz,
 				actual_hz, sclk_freq, *clk_idx, *clk_div);
-	ret = dev_pm_opp_set_rate(mas->dev, sclk_freq);
+	ret = geni_se_set_rate(&mas->se, sclk_freq);
 	if (ret)
-		dev_err(mas->dev, "dev_pm_opp_set_rate failed %d\n", ret);
+		dev_err(mas->dev, "geni_se_set_rate failed %d\n", ret);
 	else
 		mas->cur_sclk_hz = sclk_freq;
 
@@ -836,7 +834,7 @@ static int setup_se_xfer(struct spi_transfer *xfer,
 	}
 
 	/* Speed and bits per word can be overridden per transfer */
-	ret = mas->dev_data->set_rate(&mas->se, xfer->speed_hz);
+	ret = geni_spi_set_clock_and_bw(&mas->se, xfer->speed_hz);
 	if (ret)
 		return ret;
 
@@ -1234,9 +1232,14 @@ static int spi_geni_runtime_suspend(struct device *dev)
 {
 	struct spi_controller *spi = dev_get_drvdata(dev);
 	struct spi_geni_master *mas = spi_controller_get_devdata(spi);
+	int ret;
+
+	ret = mas->dev_data->power_off ?
+	      mas->dev_data->power_off(&mas->se) : 0;
+	if (ret)
+		return ret;
 
-	return mas->dev_data->power_off ?
-	       mas->dev_data->power_off(&mas->se) : 0;
+	return geni_se_set_rate(&mas->se, 0);
 }
 
 static int spi_geni_runtime_resume(struct device *dev)
@@ -1251,10 +1254,7 @@ static int spi_geni_runtime_resume(struct device *dev)
 			return ret;
 	}
 
-	if (mas->se.has_opp)
-		return dev_pm_opp_set_rate(mas->dev, mas->cur_sclk_hz);
-
-	return 0;
+	return geni_se_set_rate(&mas->se, mas->cur_sclk_hz);
 }
 
 static int spi_geni_suspend(struct device *dev)
@@ -1296,14 +1296,12 @@ static const struct dev_pm_ops spi_geni_pm_ops = {
 
 static const struct geni_spi_desc geni_spi = {
 	.resources_init = geni_se_resources_init,
-	.set_rate = geni_spi_set_clock_and_bw,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
 
 static const struct geni_spi_desc sa8255p_geni_spi = {
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_opp,
 };
 
 static const struct of_device_id spi_geni_dt_match[] = {

-- 
2.34.1


