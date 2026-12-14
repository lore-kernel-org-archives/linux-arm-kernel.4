Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B396560A262A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1i9FeSGC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CplfY+Ae;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LoASYr4P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=; b=1i9FeSGCWkhVGs
	HYYGS3IqBEjG8R7nsLRKpLoy2EWFKoAjTKk5jqbrIJmMbgF/7rfb6nfBKmLVXIFlaU2z8/nxNhnnR
	wV6MFzBNLuY0/Q4xC62gEQQyu8MyGAMzG2T1YL51va1zU12r70pABMPYfapXVgrnfvIgy0zMlhTXZ
	Ytj+duR0C8++OALSzBpSd+XmvfGi9T/sPYkCbvJYz+Y4hK6DJD/xGNE0hfKU6U7jrJRMY1oyTn3M1
	rxyTN1fzz2nsnFESOf07sE7MKbeZ3OEWFHK8OXCQkxsJU9A+cDZFSo7Mj/YOW6guDDvBTuE2KwO1I
	CcIJceP94OIDZGrIeguA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ZW-000000079wS-405b;
	Mon, 14 Dec 2026 10:46:22 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ZS-000000079sd-0zbo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:46:19 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhA3M726679
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:46:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=; b=CplfY+Aeb6NiTyCf
	7FnWupYtupCapJu+vWq91/WmIbPliPwOUSqiUcnlJyLj86E6EzNUgb9BAEUS2CQF
	5r0BivVeHPspEDrI9Ewda10fyYs44lWAw+Djh2qUEMeQH0TfmOfWP2WVgpq2H4YU
	HeOTbzchpfc2Xg3C288PEBZ47OpEMyjBQ/6Wdd77ixZ4FJWrFLlRzZe3knSZZM0r
	YBiuCZIRFUBG/bk2FU2s1llgzJ7OPjn1MuqquyXjXpTzjIzRIV9CPPL1hJhvbbNT
	JW0otS2YAU/QJS+afCGtYeh3cvUiFq6xf6mhh1N0orgIJOE0ZpIXC4wM8Dq4bML8
	NLYL1Q==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpggmm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:46:17 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so2854922a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245176; x=1797849976; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=;
        b=LoASYr4PiyrfUQAqIMY1TXO78IGoVoXx1vj/6b2iiBesNW2EzhvypbvaSbQ4CoRHBL
         fcAisPJ5fE1VhnpMMHBIEhhnkVSqOHuYIKtecTEGLo/fjx3bQtSBzFFF2KF1ma9q79Ow
         LH8PkCEkyd2pP4/VYQX3VYKCVYyAdQGmRN41igXLJo3o+anc4ks0+hF2mTEuqHPestLZ
         m31HPvbIp3YO7ssEMBzemmiCxpkk0n7ifW89V6FFTE0Z259lGDY6dY9ilE0JfTS1GLi7
         21+3D8wqJF0RfaN4M5vOvffw9pnOc7+JPxf+0UR/RMA52Jt5CjhClSc0B1rjjDeoHaRk
         yYpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245176; x=1797849976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=;
        b=B1ddyJfdTKKiOeLeCvRYJHuLvJEslGL5niS5TxDGe8OlLlJHAj/K0sZVTL0YQBO/UR
         bdlsLZ+jA8ZTO8XRQ65jqXVPNKq0BKZpMZLqlU7ZsPk8R5g2aKzbq8PPVKMXGPS1sYhr
         Nvhd3F1pp9y14r3oEY/D9egClHNwrRr1t7llDItG8wbb60kL6724lTNTlLEBMUpPUDc9
         lZYGCIPUCOLahCSnEaoC1BO3F784v6YEhfNpL4N+iwzS6ZORuZzhXuxfRwHCUuxsG/48
         3jx9l1s6GUOhit6wisa3qbCWvfQyFRU2OVjrFPCFLq1BEfGAz64YBOeD4pxghO4qFGRo
         BI7Q==
X-Forwarded-Encrypted: i=1; AL+hErH7jrZDz7x2E0QddOEkIigQ0IuMYZx7WjSfCxT0qodm4CNDBvnqe7d0WSCrx7cPG9bo2d+o/aGdA6oEQ7fmUW51@lists.infradead.org
X-Gm-Message-State: AB4q+uGM2gZVKVsVABWFoQwxW2XWdSFr/muXUFWzM3hf0FMYRdKC/oXi
	AosbVRV/vF7fqe6URYg1PiVbeVVjAFtUedAq/RBvT8agm86i9xZDfwtSUAzwZ5XE5MD1z7AvFPO
	j7IXHRhaGh3ZVAh29YZ+8Lj1mE9YaPbZGhTBLjClDaE0amYoUpSrnuIxp+89LeN5Dp4xVdwytbK
	bsuw==
X-Gm-Gg: AZFdTZd749pryENyVSYmG4h9xstCWNL9E9jovrmvzA5RGTGqeXxUpdGWPIKoEYtZ8QE
	U8meAa/mTUfHD7y0f0uMUwE97aPcOFxb/jM3jcqk51lmYLtCLfkPbL6nleDUSlTH6JX6iTEVwS8
	z744M5ZMw83ro3wCQZxR3Gqo+EO2WJ7uOomYNW5hTHoL2U4tpoE/5hpZBCIE0vbMbmDnRPoNSnP
	7+M4KnenX47NuncqwQN1YL4DzNz1vikdQK5RK37UFQVO5wkxzRVs1SIjQEVDghvYGhKo+gJBKmz
	C3dCf8nyWmQcLxBhWVREy5pWZgPbaJ9uDX/OuSppoeOWtAgFhyoM0EMU86LzFgBDY0j2RyIT/FA
	DYPG9XiIebtaxQjuo/FdfrUXHMOYjcV+ux3UHNn+wKfgKAqaqmI2xVSvS1EoOW726G6LwM/4I2z
	QoGSBUU2nZy0YyBoTzKs25Pk/a/fjCLmSGl3ftWBAoIzymVvK1TA==
X-Received: by 2002:a05:6300:8b0f:b0:41e:880c:5148 with SMTP id adf61e73a8af0-42341d1d01amr4945288637.56.1797245176178;
        Mon, 14 Dec 2026 02:46:16 -0800 (PST)
X-Received: by 2002:a05:6300:8b0f:b0:41e:880c:5148 with SMTP id adf61e73a8af0-42341d1d01amr4945261637.56.1797245175588;
        Mon, 14 Dec 2026 02:46:15 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:15 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:31 +0800
Subject: [PATCH v25 5/8] coresight: etr: add a new function to retrieve the
 CTCU device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-5-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245141; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=92wtjCsZdG5gNs/9XmoXP9YUor3OE/tpzc4V04CPpac=;
 b=Cya5AkTsjjzX4toDMPISvxe5T7BUYi4ar8k1+pteV29pCjCMyzALw9O2dQxpCEdPqzQB0g5aX
 387dKitYXibDB+7QUXTXGNgjhFHhr9enimbww2GKhH4Kk/F2v3M79/U
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX25RtsMBR2AfN
 Cz9bfPYaM44zovwKm5k3z36ON+9bw3De0zzQl3sw2MRKmteBrPJU6d02QJfICBSmb6NohkJJN5B
 QFOZVsu/7WA/Bz9lG6zcgLqMXdd/huRIixgaPjJSjT5pmhxwnXH7Dz528+jkuXB3kWHRf00Oy/s
 1bFPXdTUxzrWC+YVa8J7r/O5ET2v/88wWUOKU/wvnqWBHG7DAGOHAksW05hnGanM2UhGIcfDoZf
 UVTeuKkHkacQ1q9Mf4mSnCUWev97y//mdKAkqjbBa8HPVQcgp5mNwsgGFqvUwibIMGRd+L/h+0H
 0LmWcs0W0pHWRjvqxk2wAl8ky5QtAyb3BjNxNKhkn3olf2YbExLC3Gh0DqWF4mFXNN1RJr+kP+Q
 XS0WtZEUBE8dtsUICfL4TXxUWWEFXfZUJ1aWPVrYGxnCsXLZo6at/MzHvxmjuhZwd9YAJQbIf/J
 F+9U8IkdVDK9ccqwWzQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fc8f9 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: fkxhHcTgQGpotGzudpLyojZJodd7tk_1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX7Jq6WGHwWOAP
 iWX1W8EWZm/b3kxTKbyBWphSttjlnAe+SJdep/0obCHFU0aiDH4EpleCNmrJ64J0fh38jz5oxIx
 AWGgCYK3i4EHA2+N8ZAA8j53lwd3bl8=
X-Proofpoint-GUID: fkxhHcTgQGpotGzudpLyojZJodd7tk_1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024618_425350_951C2F6C 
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tmc_etr_get_ctcu_device function to find the ptr of the
coresight_device of the CTCU device if the CTCU device is connected to
the TMC ETR device.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 24 ++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  1 +
 2 files changed, 25 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 774f02898545..0e9870906386 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -865,6 +865,30 @@ tmc_etr_get_catu_device(struct tmc_drvdata *drvdata)
 }
 EXPORT_SYMBOL_GPL(tmc_etr_get_catu_device);
 
+/*
+ * TMC ETR could be connected to a CTCU device, which can provide ATID filter
+ * and byte-cntr service. This is represented by the output port of the TMC
+ * (ETR) connected to the input port of the CTCU.
+ *
+ * Returns	: coresight_device ptr for the CTCU device if a CTCU is found.
+ *		: NULL otherwise.
+ */
+struct coresight_device *
+tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata)
+{
+	struct coresight_device *etr = drvdata->csdev;
+	union coresight_dev_subtype ctcu_subtype = {
+		.helper_subtype = CORESIGHT_DEV_SUBTYPE_HELPER_CTCU
+	};
+
+	if (!IS_ENABLED(CONFIG_CORESIGHT_CTCU))
+		return NULL;
+
+	return coresight_find_output_type(etr->pdata, CORESIGHT_DEV_TYPE_HELPER,
+					  ctcu_subtype);
+}
+EXPORT_SYMBOL_GPL(tmc_etr_get_ctcu_device);
+
 static const struct etr_buf_operations *etr_buf_ops[] = {
 	[ETR_MODE_FLAT] = &etr_flat_buf_ops,
 	[ETR_MODE_ETR_SG] = &etr_sg_buf_ops,
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index e94bd74e7c08..6fc0b136bc05 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -476,6 +476,7 @@ static inline uint32_t find_crash_tracedata_crc(struct tmc_drvdata *drvdata,
 }
 
 struct coresight_device *tmc_etr_get_catu_device(struct tmc_drvdata *drvdata);
+struct coresight_device *tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata);
 
 void tmc_etr_set_catu_ops(const struct etr_buf_operations *catu);
 void tmc_etr_remove_catu_ops(void);

-- 
2.34.1


