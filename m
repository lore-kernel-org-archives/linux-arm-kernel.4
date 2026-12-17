Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909D6606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+YYlxEa;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T9/YO5Hj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBNlMOwa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=; b=3+YYlxEaBuuWsS
	rq7rXby9kUkVGaPkXbwQEXYdb1KRJpyH4oKBUTlI2jDjWZw7H3aoTU+AEy+SE7oz+geJQRLZHHbD9
	yUMLeUFzAg3++0cePW3Mk24HwFmIy4224lzzj5Qva/LQ9nd31hH1yLBb7MMpuYxsZ3sPZmKzTVC79
	NyLj0KeyLx2XG+4TL94Pm0W8uYdrX/5UrShUeGDqf7TEF0RLGdNpwyVcSa93n3Jeilm18qasaJsfz
	rqEtaX0vB7NmMdifx9pZ00DyGbIg5WP7q066a5bFlmlAx8ewjkilF4ABjQE+7unW+nEW/Ieb2C5xo
	YOwlRUyVQs0kznSW17vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Ls-0000000GMhj-26fZ;
	Thu, 17 Dec 2026 10:04:44 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Lh-0000000GMaM-24La
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:04:34 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bwpM2395354
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=; b=T9/YO5HjqZcCL68H
	tjywCdvYXe0MJU7zNgpbomoeS6iNzxe7Frq5GHQSscDET0XyKXDFbbrR//1bUXgZ
	fX3aoWogU9bRIRDjhk15McGHXo6FiCckin9lg+aAYRBAGu2Zk+BZPQ6TpVahhUjA
	7z0R2ifE/zDuNki/dLHh/RkTDotd8iEVG6VYD34jXRcPnvUI8456JRSHwmYAvJqY
	BCdzPh58lsqfx3xQP3wdWKJybcemmiQOLQLTFR43Gaqy4GZj0WirdSum0M5wEOUF
	tkOSUjKD1VGAdaXhuCoGbWkp16qQg8iClvGaKNilDhgFMsAE6gYRQvncqvpU98rd
	jdAUTw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkqrq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:33 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f033dc37cfso6897225ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501872; x=1798106672; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=;
        b=CBNlMOwaWCD8FNsrNsYPd4hQ9pswm+LhHsfPQBez/dK/2JR3Wl+j1imOg2SAQVYfkn
         E8zQoCiUcg8Mv/OTe+GAykIXaTAnt4fRJZ1L0PfLYlVyIHJdO+Y+ZNCBOCzaAt/X5OVO
         qvsfvSFYdtsCyfTzLva9DXYt95/xSLuLMuxDQ3WKTIIEgTRAPLNuQrEO65DZ8pT+sKva
         qKubKpktF2u8JFAx7+xX53bdxAtYi99WLS8Bfxulqp3sm6Obv63DyIxGhw8ImSAu30IS
         BY9ZPDUQg1/ULY8nB0uk80L8f0s2qD0Ls+idHLXccRF9cCxbm7xlp3Y2HZr67/ukrsEI
         XGjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501872; x=1798106672;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=;
        b=KQzTDr+NvxC1kSa5ADJkMUUgcaOTNfpVeq10mUS09ROsSsWK2wVsASUFv/TtkaHPXC
         CUVLQU3enGdwqzr7cHayvrXNM+Iw0kjuj0WeW4irblICTJH9B2ZzhrHGdRWkmKq57RPX
         tEI/1HjTD6J6q9GBo20fBTPJ5oElYlM9AZkmeYQcHoAZxGAkHwqN+JnqJp0cQ/26U7tM
         ATme6r22RzcEZG0mNGMuB/NB3VjZeCP05jgbqrzu9BNKr5kBvIBsryRs/hdcH04UshO1
         8VoeoXJT6wNKNANzAjTqTn8CJ+8UNZeRKNnyZYP+11SWMK8Myp5NnSEgDbNIIH+ehlZ+
         8myg==
X-Forwarded-Encrypted: i=1; AL+hErFNs5R1dyhkXBorm+Dowl3c7zXJJ1dTkcRlhZstSdOOFD0StE9kc9kZLAh3yhsYixZAzOmltRyxi/T4ar+CoMQh@lists.infradead.org
X-Gm-Message-State: AB4q+uEiW6WI/YnFRMFswb3rqRlzjF8LLRIWPsVEcJ0ILyLeT9e7Uqme
	bdu10VLrr9VU+beUxgJQv5eaEdv4XbfinjocjhPaP5Rf0egAeK6CUJknIdtY9tYKBFIUmPrrKYX
	WgzyweFpN/PTPpG4F8G/+CweJPW98thrPXmAp+FU86ax4TTo7MjdtwwSTPOwXMswRoh7Pijv7Ar
	Lezw==
X-Gm-Gg: AZFdTZfDSFxRdUStB594YcpB9CKtHjLVUbytOCLaJd3uFTXYRvioYFxrfDMXCuPe5sS
	p2IKN3iERREuqzQqtcd8zxTMtCFrI5kthIdINu8rpT3w88BA3DmY5TZFqKqPKk/QjpC+oMIylGW
	K2dGwgorMXTEpJl0e87YoCBXL12+9pw3+gOL1QGi62BL0ZabSnnLH4vb2weCvNO2cyGOf8rQye+
	L8usCdlQhu+d6Tf5/MK9mBA6vjy6uGSAkyhjQDuvJuCbpD2oXrIIdSr4yJFFWlulL6y8PBTqM+A
	nDfOJndYF3+Nd3XvBGDnHCjwrVDK7T3NtEEYWpU3sQV/EZm5lZUFGi0PukzJs3kSm/+zmM2l7We
	dZJifxJoGs295QjX4/BfKz8lqd6xkcVa31KueqbAXCQbJ6qwtOumuv5ABj2pifbDaFVhRha4BEz
	ySlW/Yn7hP5YYzKeBzktAxIzucIerI+ViFGdzdKgdmwOQ0pAmdzA==
X-Received: by 2002:a17:903:2ac4:b0:2f5:3332:7be3 with SMTP id d9443c01a7336-2f5488dc8b0mr12921925ad.6.1797501872437;
        Thu, 17 Dec 2026 02:04:32 -0800 (PST)
X-Received: by 2002:a17:903:2ac4:b0:2f5:3332:7be3 with SMTP id d9443c01a7336-2f5488dc8b0mr12921685ad.6.1797501871983;
        Thu, 17 Dec 2026 02:04:31 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:31 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:28 +0800
Subject: [PATCH v27 5/8] coresight: etr: add a new function to retrieve the
 CTCU device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-5-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=4lXN3qezWhtj9uVELdB0aePAbtZvzrbWMQz7/yskOeA=;
 b=0bH34ytsY5L/1Or72fpI85oHiA2xgrd34YCHR7IGCMeSfAzURHQxksQn0En6y00vfVc+/X3AT
 qxcABR0rYWlCfnZYefqonArMLbNqU6jROnmUuJlk20lLNgTxi0oQAZt
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: rFIrWGQphihKHd-oHniLzbqThAbqUlPc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX9EepJ4WKD7yb
 mJDJb8+nuzTNP5nEOMnr6E6QM7aM94HenmE6RCYEecMz9fwORUulHnu/Y9MaF5mXNsOKTwuQukE
 cJCXRKDdDXdwZqXUmUrO31tVtImZlSc=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23b3b1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX7ePKF3AgK9ao
 7TZ4GeX4wGP9RZYeEEk6Dd2kqwCpa+EcXgliQWaF5viOx4O1CIVDwj6LYhRvvcbQyX9cpxMmyZA
 mwGNPxZvTAMRVChoFGztmaXUe4qxiJo0Rw3hPJS/9iBt0LlxF6B9litwxAeXvej8biI8HBl/AO2
 QKi32ABOC4Zq865nWP4FJsqPTMv/+4zvm+rD+APQuWvL6PSzE8aAI8jYWBCW0nKb3kpkZHefcot
 DozoON8GnrAl9F8h7sDrZ81ASGabCixjXH6RIHFGwoxes7Gzoik4795viokbj8AZdPB91TikMXT
 GkJZGTJjYwp0Juyej9g3cf5qY+TWDNFtjRZMqVh95SNEKZMnVOPVNZC2kKrWuWVk0vVlhKeWVdg
 8vV2TeRTvsmfJqhjiyv2PLw9FOeTzOm/sS0Qs6VbKBbD95POAhcEBb+h782uZV+5abC+h2elBNv
 fDwGQ0fOz4WtRs1W8jQ==
X-Proofpoint-ORIG-GUID: rFIrWGQphihKHd-oHniLzbqThAbqUlPc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020433_564176_D7DB5979 
X-CRM114-Status: GOOD (  17.20  )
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
index 12384109fbda..569616f22999 100644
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


