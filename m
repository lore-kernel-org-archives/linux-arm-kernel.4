Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688B6606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 06:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jkK1kHdc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f53Rddlb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DCBfPvLB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kt4Y/tS5GOU4+L0D/QAUskc/3As8O+ZCdgiMBi7jF5g=; b=jkK1kHdchfjT/K
	VTNP99BHfZeNPlKBnZc0C21jFY29rpThICTcSruLc1XQr7zVgTIQCE8Uu/3LMuXMOoq8Ysb5dMEUS
	6N7HHFmkcgMKgIFyBxuPMYfK1wd3+nkTn/Is939CTXat64HxackI5uCh7ozZszsmvbxLsRAOlgCou
	vuNNatV2b64yIc3cDYcj8nF19dx3eUPWx6lRs+O6Ao4va9TQ3ZYzRJpRX68mXSQkMgQopCZljTy54
	KHthbp/eZtyZYcPFz+XlyBhgg1og81+OYWl6/ukCvemvpbHxEBlrb+TbMJDGC5XW+Y3B3pn0Wy58q
	Wg+R+TVJIAT2bH5QWx/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczYX-00000006Jvw-0Zto;
	Mon, 14 Dec 2026 06:29:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczYU-00000006JuO-1BvX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 06:29:03 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE57InJ1946452
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:29:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kt4Y/tS5GOU4+L0D/QAUskc/3As8O+ZCdgiMBi7jF5g=; b=f53Rddlbs4M4JVQ5
	BudhUiPydHuHSDC10gSeCX3d1OkkSZ7LZfAQ6Wh6dij10FXpJSrMzdwHppGvpzcX
	+7MtKovolX2n5EP0O4r4++600uHbpM5g+fXDiFx6YS4xq632J7mNnkGyQcEHgW7t
	pr233MGQ+uCKl7nErsj61zUISBf5ExPNm72pCvu7vyB3wwHcJbpUb4TGQEfdszAC
	NhEFWrhy9lTrEKVJ4DgFfkNjwovbiE9AMp59mY/fOO3Ke1jnSDOcg7I+N2oo6N9U
	vQaJmKh+qTKNUSroIep6wxj5HAuYaXEuN2gHryIa7O7qsovpSU8q6t+ki+w9tRUj
	TMRjKA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gr7ke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:29:01 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f3fd180b58so41140475ad.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 22:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797229740; x=1797834540; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kt4Y/tS5GOU4+L0D/QAUskc/3As8O+ZCdgiMBi7jF5g=;
        b=DCBfPvLBgKcAj3dz1KJWT+47IYv0pcu1NphTPmCMB1Ao7SV5GZIqOtHmj/m5kTvGC9
         R2SWPv0FqyQHPVESDfuQqZEMrPQfkOLo+tSnUPZe650MB0TfGZIJyec4CO0WldrtAL0t
         UxWyTaH7DPl/xKrYqzd3F8FjxUrHqPo5Bzzs2MiiB6uqlMz8kVcmj7MEwCYx0BdtCUp4
         Ap8NAQp8Ua//g+vA3dvKcwhq4Kpmwma/KvNyLEEGgF7o5zQT09orYuBxLeiZNAU9nOcf
         HFnHRi+xMcPRshASeUtd4fYoJW/jRPJKVJxZOVRSDcKNszAG+q6tosO1D2VSCBZThcat
         RDHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229740; x=1797834540;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kt4Y/tS5GOU4+L0D/QAUskc/3As8O+ZCdgiMBi7jF5g=;
        b=y2FjmAI2HHN+yzTTDzNxgms9hL3FmrgAFofTZw2+3kpwnJO2fSWao8/xmkWR44Q+b1
         NkoEHYvrrH4choEUaw5dKnV32l+JDG2cGPE/mP6CsvV0nDt+6SZFfa8GC+XZN/ccVeIQ
         mkg7wDudYSkytBqr/fgTeWIXDNhNTQE3MbcA+bH9rvmvpXxcHryp1h/fZ62RQqaVyCK8
         TlXo5u0+f7sk2GRhxtWdFIevv1OS7c5T1lkvwE259peSYG7aaWb6QewXKfLAxFZEa9i8
         Iu+89r21DIt0OaP1aTa6zUamBX8OlB0uIdubrI8vU7pGDBIYPSfak2cLOoy5RcCMQpjj
         zChA==
X-Forwarded-Encrypted: i=1; AL+hErFfuleb8titwKBK7FPgRMuhgRWbNyJKGtewcfRQmNudPqrVARshtyUjty0ZMwsYes63qWFBh4EYvFUq7xF5tvFz@lists.infradead.org
X-Gm-Message-State: AB4q+uG8SBDsjHUcJLYUjtjyPYKWDAlNaj/7rqeRiJ2uLypxhfPDfk1A
	9Rd6p2141oqz7h30/gf3JZhe2KfqR9JaFKcL1Tjim22Iqsb6A2MYmvXnd9xZbR+63ijhFjyUM/G
	ziMUDi/s38ZVwajEsMe7PWSRKuGMovVvPdb+7vjb4LUHSXDd3J05Acv3P8AJGPGJuHhN7TxOKaQ
	LrhQ==
X-Gm-Gg: AZFdTZdtdF8FcGDwJctQOH/PcPFovfV7TL1xYIoVt9zjMZEvUXDP5vlcTBQwHOKQamT
	XRPCodFDlnGpaaQP34Yd29x08oDS0bMoKHTO4VMICLxcI8p7+9OjvlLOvoUJLKkzdBqKHWoNBAs
	ILwFKBFnArWdf05ejdI2CsF8RqIwdg2jgyKzzf3PWJtT5MY1ELz23IALGvcQPGfSKyU1VDmyX+z
	th/fQRQhkZWV1JHFxOfat4IAgl90bE7iowAF6TT1k9Vx4yWQ6f3gRjmjEWSEVTZoPAVuCzhOqYU
	g0Biw2fCvysRssZn4oAHftYf0kjWLizbZaKDa3Ge2IR3DXhExVOQy/HRB03e+S39EoZfl63Ep3a
	I+X+WkXyF9xb7kO2r5/yvu08xwNCoNzemPFMetwHewtnz2rlf6YNTo8j0iDSJUYGdyXDnhtKBhV
	PPn9H6TcthIqyYLQ==
X-Received: by 2002:a17:902:ef4e:b0:2f0:6576:2815 with SMTP id d9443c01a7336-2f4a91f5750mr36096165ad.1.1797229739834;
        Sun, 13 Dec 2026 22:28:59 -0800 (PST)
X-Received: by 2002:a17:902:ef4e:b0:2f0:6576:2815 with SMTP id d9443c01a7336-2f4a91f5750mr36095845ad.1.1797229739124;
        Sun, 13 Dec 2026 22:28:59 -0800 (PST)
Received: from hu-smankad-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm32635435ad.16.2026.12.13.22.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:28:58 -0800 (PST)
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:58:41 +0530
Subject: [PATCH v5 1/2] irqchip: irq-qcom-mpm: Register MPM with cpu_pm for
 RPM notification
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-b4-shikra_lpm_addition-v5-1-6062abec3ce2@oss.qualcomm.com>
References: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
In-Reply-To: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
        Darren Hart <dvhart@infradead.org>,
        Davidlohr Bueso <dave@stgolabs.net>,
        =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sound@vger.kernel.org,
        Sneh Mankad <sneh.mankad@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797229724; l=6883;
 i=sneh.mankad@oss.qualcomm.com; s=20250818; h=from:subject:message-id;
 bh=McHDIBEyf6dorXE4rzzSRrle8sBt9jD9J4O2nE89s1U=;
 b=rS/SwQ4eLnFamGC4j2lHTmSabeXbdN0dW0a7aDa/9GB+BjDl5ksAGE1OVFDsv2v5AftB4Mpy7
 f+rKYksvXm9CorJorgVwntz+npyo/t7/hcsLHVagnGUU4oaYlmNFDgb
X-Developer-Key: i=sneh.mankad@oss.qualcomm.com; a=ed25519;
 pk=sv57EGwdcfnp6xJmoBCIT1JFSqWI+gawRHkJWj/T2B0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX9igTMfk6UlSb
 6TN578bulWUqZzvlYARIy05AmirwhTuBMZvjrJzSxvnf7GJov6PuaNCqbyYzeW26afp3Y/GpxHR
 sXS1Qtw3F7zPh6nqTsgm+B0Gwma2z7FKn35UAlLKg+B0udbXKI5Tk0Nj2QegxA8jHMCP9Z1kgrL
 4bISU6rl/XvbC7r7IbODCdeOivkmxbM6TzwXGKlPvbF+5jdP8Z+RomaAdmbnrQ9v23/YFBRwbnD
 c6bUiLV/5ZwWRz3xP/NCN7gIjKRJxWh1fSFvcmmCWekv9dzwSgsxvHH9qSDhdUhfGIkIfcw4Q8X
 3/ANdACbtkQBLxw5/3ImGt1PwcmHtPN4KtMOA90sABfTQFhnivXZzR0V0wZhP9Fbp/SD+kVLrpD
 ClP6+GG7y3iLRGoupBJXtajhvh9q8npkgsu1nPacKdnP6/HAYYbfJrb7kXe7FdXZjngBk5VaFgX
 lqDnZ0QKCWEI9rOaHRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX/ln+IjXzwZsa
 dIUPGtVqKNLEpwaZK2Qz/gjXda2KkggBtfzhE5YmSBCGxdH/8anS1F6g+zMw1b/1Wqa/vXDNSzU
 L9Xc2IokFGNxhwdUqewAbF4F6kUtifI=
X-Proofpoint-ORIG-GUID: a2tCR1STDX6fBMbXH19FiZNXLII4-n4c
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1f8cad cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=lt-0Ylhkz4Il63NEeiEA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-GUID: a2tCR1STDX6fBMbXH19FiZNXLII4-n4c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_222902_448961_7358384A 
X-CRM114-Status: GOOD (  32.57  )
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

MPM irqchip needs to notify RPM (Resource Power Manager) processor to read
the latest wake up capable interrupts when the CPU cluster is entering the
deepest idle state. This is done by sending IPC interrupt to RPM and is
implemented as .power_off() callback by registering MPM as parent power
domain to CPU cluster.

Such implementation earlier introduced a hard probe dependency between MPM
irqchip and CPU cluster power domains. That is MPM irqchip needs to finish
probe before PSCI power domains are probed.

The above problem has since been resolved after bd7f488a8e5d ("cpuidle:
psci: Fix support for probe deferral by dropping the faux device") / [1].
However, it makes sense to remodel the RPM notification in MPM irqchip due
to general consistency.

MPM is not really a power domain provider, all it needs is a notification
when CPU cluster is going to power collapse to carry out the RPM
notification. We can register for CPU_PM notifications for that purpose.
This way we can avoid such unrelated dependencies.

We cannot register MPM under CPU cluster power domain and rely on
GENPD notifications here, since that way cluster low power modes will be
blocked whenever some consumer of MPM, and in turn MPM itself, are
runtime active. This will add another unnecessary dependency for CPU
cluster low power modes.

For now as first step, register with cpu_pm as a fallback to manage RPM
notification. Trigger the RPM notification when the last CPU in CPU cluster
goes to power collapse.

[1] https://lore.kernel.org/all/20260909134240.685115374@linuxfoundation.org

Signed-off-by: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
---
 drivers/irqchip/irq-qcom-mpm.c | 113 ++++++++++++++++++++++++++++++++---------
 1 file changed, 88 insertions(+), 25 deletions(-)

diff --git a/drivers/irqchip/irq-qcom-mpm.c b/drivers/irqchip/irq-qcom-mpm.c
index 181320528a47ac1bde6cf7d2d0a9f79499990092..c7a00bf16e0ca7d46885b5a01b478352b523ff03 100644
--- a/drivers/irqchip/irq-qcom-mpm.c
+++ b/drivers/irqchip/irq-qcom-mpm.c
@@ -4,6 +4,8 @@
  * Copyright (c) 2010-2020, The Linux Foundation. All rights reserved.
  */
 
+#include <linux/cpu_pm.h>
+#include <linux/cpumask.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/init.h>
@@ -85,6 +87,9 @@ struct qcom_mpm_priv {
 	unsigned int reg_stride;
 	struct irq_domain *domain;
 	struct generic_pm_domain genpd;
+	struct notifier_block mpm_pm;
+	cpumask_t cpus_entered_pm;
+	atomic_t cpus_in_pm;
 };
 
 static u32 qcom_mpm_read(struct qcom_mpm_priv *priv, unsigned int reg,
@@ -292,10 +297,8 @@ static irqreturn_t qcom_mpm_handler(int irq, void *dev_id)
 	return ret;
 }
 
-static int mpm_pd_power_off(struct generic_pm_domain *genpd)
+static int handle_rpm_notification(struct qcom_mpm_priv *priv)
 {
-	struct qcom_mpm_priv *priv = container_of(genpd, struct qcom_mpm_priv,
-						  genpd);
 	int i, ret;
 
 	for (i = 0; i < priv->reg_stride; i++)
@@ -311,6 +314,55 @@ static int mpm_pd_power_off(struct generic_pm_domain *genpd)
 	return 0;
 }
 
+static int mpm_pd_power_off(struct generic_pm_domain *genpd)
+{
+	struct qcom_mpm_priv *priv = container_of(genpd, struct qcom_mpm_priv, genpd);
+
+	return handle_rpm_notification(priv);
+}
+
+static int mpm_cpu_pm_callback(struct notifier_block *nfb, unsigned long action, void *v)
+{
+	struct qcom_mpm_priv *priv = container_of(nfb, struct qcom_mpm_priv, mpm_pm);
+	unsigned int cpu = smp_processor_id();
+	int cpus_in_pm;
+
+	switch (action) {
+	case CPU_PM_ENTER:
+		cpumask_set_cpu(cpu, &priv->cpus_entered_pm);
+		cpus_in_pm = atomic_inc_return(&priv->cpus_in_pm);
+		/*
+		 * NOTE: comments for num_online_cpus() point out that it's
+		 * only a snapshot so we need to be careful. It should be OK
+		 * for us to use, though.  It's important for us not to miss
+		 * if we're the last CPU going down so it would only be a
+		 * problem if a CPU went offline right after we did the check
+		 * AND that CPU was not idle AND that CPU was the last non-idle
+		 * CPU. That can't happen. CPUs would have to come out of idle
+		 * before the CPU could go offline.
+		 */
+		if (cpus_in_pm < num_online_cpus())
+			return NOTIFY_OK;
+		break;
+	case CPU_PM_ENTER_FAILED:
+	case CPU_PM_EXIT:
+		/* A CPU may have entered idle before notifier registration. */
+		if (cpumask_test_and_clear_cpu(cpu, &priv->cpus_entered_pm))
+			atomic_dec(&priv->cpus_in_pm);
+		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
+	}
+
+	if (handle_rpm_notification(priv)) {
+		if (cpumask_test_and_clear_cpu(cpu, &priv->cpus_entered_pm))
+			atomic_dec(&priv->cpus_in_pm);
+		return NOTIFY_BAD;
+	}
+
+	return NOTIFY_OK;
+}
+
 static bool gic_hwirq_is_mapped(struct mpm_gic_map *maps, int cnt, u32 hwirq)
 {
 	int i;
@@ -415,26 +467,6 @@ static int qcom_mpm_probe(struct platform_device *pdev, struct device_node *pare
 	if (irq < 0)
 		return irq;
 
-	genpd = &priv->genpd;
-	genpd->flags = GENPD_FLAG_IRQ_SAFE;
-	genpd->power_off = mpm_pd_power_off;
-
-	genpd->name = devm_kasprintf(dev, GFP_KERNEL, "%s", dev_name(dev));
-	if (!genpd->name)
-		return -ENOMEM;
-
-	ret = pm_genpd_init(genpd, NULL, false);
-	if (ret) {
-		dev_err(dev, "failed to init genpd: %d\n", ret);
-		return ret;
-	}
-
-	ret = of_genpd_add_provider_simple(np, genpd);
-	if (ret) {
-		dev_err(dev, "failed to add genpd provider: %d\n", ret);
-		goto remove_genpd;
-	}
-
 	priv->mbox_client.dev = dev;
 	priv->mbox_client.knows_txdone = true;
 	priv->mbox_chan = mbox_request_channel(&priv->mbox_client, 0);
@@ -469,14 +501,45 @@ static int qcom_mpm_probe(struct platform_device *pdev, struct device_node *pare
 		goto remove_domain;
 	}
 
+	if (of_find_property(np, "#power-domain-cells", NULL)) {
+		genpd = &priv->genpd;
+		genpd->flags = GENPD_FLAG_IRQ_SAFE;
+		genpd->power_off = mpm_pd_power_off;
+
+		genpd->name = devm_kasprintf(dev, GFP_KERNEL, "%s", dev_name(dev));
+		if (!genpd->name) {
+			ret = -ENOMEM;
+			goto remove_domain;
+		}
+
+		ret = pm_genpd_init(genpd, NULL, false);
+		if (ret) {
+			dev_err(dev, "failed to init genpd: %d\n", ret);
+			goto remove_domain;
+		}
+
+		ret = of_genpd_add_provider_simple(np, genpd);
+		if (ret) {
+			dev_err(dev, "failed to add genpd provider: %d\n", ret);
+			goto remove_genpd;
+		}
+	} else {
+		priv->mpm_pm.notifier_call = mpm_cpu_pm_callback;
+		ret = cpu_pm_register_notifier(&priv->mpm_pm);
+		if (ret) {
+			dev_err(dev, "failed to register for CPU_PM notifications: %d\n", ret);
+			goto remove_domain;
+		}
+	}
+
 	return 0;
 
+remove_genpd:
+	pm_genpd_remove(genpd);
 remove_domain:
 	irq_domain_remove(priv->domain);
 free_mbox:
 	mbox_free_channel(priv->mbox_chan);
-remove_genpd:
-	pm_genpd_remove(genpd);
 	return ret;
 }
 

-- 
2.34.1


