Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28552606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 06:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FOfDUq5m;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NY7W+3Cc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ULGCdgES
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tRdnRFmqruplY78Pa6Z2ZLGU2vkvtV1mY6zG6LGoEwQ=; b=FOfDUq5mgODZHKctSuUW282SyI
	L94PlH5c3GPOWGUOdJD5uAGhxTjhiJAL6kPEGErNPlHbn74kubSxOeJgztnQA/jEEIdok/S7inMUa
	D0HX16mVVY7Rf8TdwU/aXfrDXFl5I8OmnAU9YAuYvWGL/qsWKLXX5weO6P+Jo5kEAQOwHi4SBQua2
	S+WcQFDbl9ZOT8p12WYwyrvp+5Ub3298rmHDuz1+TPFKJCFJ0/2sMyODy6USLf5Iz96lQZdVJ4U2g
	xHlQQ0KCjJdLEv83m+gVUxoDgDRf8um2dguzKzW8J6Beanq3MT1VbSwAyoaQcNcdKR4yzFV9xDIvr
	IQA7WcTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczYR-00000006Jtd-04DX;
	Mon, 14 Dec 2026 06:28:59 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczYN-00000006Jsk-2Ngk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 06:28:57 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fKex3973301
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:28:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=tRdnRFmqruplY78Pa6Z2ZL
	GU2vkvtV1mY6zG6LGoEwQ=; b=NY7W+3Ccl87ZbIUa3ZA73JLpJD63+x5+YsTlY4
	tdb7izFIGpZwWh1oepu3Z98lbFSjE8j8cElxXE1sKO2NRx8+2axcqQlidldNso3X
	kb5eDc7/EU4kUz2aNE/nVuDHKsWyXv32vlZ6ue36ZZSAY6zdz59MW5VizXbPChIz
	thJ4JjOOZOoMbAWf1ROGNTrKnayLqsaUO3m64SLmlqUWKzija0rtpZY9rDW3ZXx1
	H3wrxVx/z0zEht+Fuf+5lpr41HBw1xzt8tRZjPlw0Mxzyb89O+KAHq+7SxZ+A68+
	SlA7TQOd8wUs5iWEVdl3EvoTB7de9CqxOpV+1J3xKyv00HAw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygdcm7q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:28:53 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0717e54b0so28797935ad.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 22:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797229733; x=1797834533; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tRdnRFmqruplY78Pa6Z2ZLGU2vkvtV1mY6zG6LGoEwQ=;
        b=ULGCdgESaHEs4gwlKM9wU6eGowPa9bJe872KZEwXcVRbxjhseFYWyXhx1OWHuUC1dT
         9aGFPL5BeGxhs2oR+IMAkn6GepVtRJGmxGu4hclb57a1d2ezJnmXMXSHUX5wcWx5TKZg
         reMqGY0bazusKPdfR7X8zEkosAZzWHNUHAjrNCk/MsA2IYxnB+gpbUxphGag3Zvv5s6u
         gI6qHHWCRsa5BrBdy8QLlw1IBRK615okb6NCPz2Ksw16sf6AiiHqroePO7f65KyBdfd8
         nSNuwGRqohBmDm1K6TBVHOXxlplfxgsj+OOW94PSnuuEDetTMcya399SxwUiR1EOz1Ki
         p1ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229733; x=1797834533;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tRdnRFmqruplY78Pa6Z2ZLGU2vkvtV1mY6zG6LGoEwQ=;
        b=i7bNzqB3HIEH5GHFR2MTzO+jk0vavsYkpyxFp8bikKEPWkbS65RWhmWHWUsVHvTX+y
         ImAsz1w470rd9s9EC+Ssfxwaedub4mjworHw2SNUjmB/zgo1OUTM+XrcbpK2SBOrR2wZ
         /pvZlswCXHChOASlmfEkvQsDgxxsztxLykdvPsBvEZnAeGpcdDs/mbSDAQWzp54bqoNd
         SrLWmqKiwwssXmy7uDEg/3oaS2U12VY0C80L7QsxTCQ8nLWycig0XeOLl056nxaKCkaR
         wP+3LBdWA3SqPVf2sjPo0OMMCn34xUL5txvok7nSnfxWP4fjpNS2xfnCpLh3n3ZLHHTX
         ZICQ==
X-Forwarded-Encrypted: i=1; AL+hErFV8xPwuLoUrk6So7Pg+epa5mnyjOV5L//4vQXz1wb6qNnZkYd+ElUTfzydOvBIcVf6VDufJ0triXDk4e0cmbuB@lists.infradead.org
X-Gm-Message-State: AB4q+uFdh66Aj2dMHDiODLD7w8yTLykOKJHzgBK/rir36gnqlcfmbstN
	96J2kJvBVwtO1nb6d2o9eSJ7fN+a6IHPX1/NKcS7u/CPHAe7CeAuq18hdoDOXZ2zybWXMibUt3V
	6rj+lYgSq2/JxiY4WZxpELY5jwtO5DvtzhbpIsyFpvI987cwIALtchORTywM9PM1+fFoFZ5tOsE
	0gNA==
X-Gm-Gg: AZFdTZcXx/rb8cc15X2wzOU2zNQsHoMuxFnwjFI8P9ql/uSr/E82JVhbhU8jOCswtzG
	IaatHlfE96X7MkzSe3c5+C7LP0B6AtOWRs1/GsnAISMLUGvtDnfON+NMs/IPVJXGO9B0vyXYejo
	ppS6UYUa4SWpLdFs5xtrmnLbmN2u84yxPpG9TXGkRCGM7LJvPvC+QGPKRzAjHxr1tP3Ama2h5qD
	jGw5ngoU/IGk6cTSfffNJDwffYXpJNhsRR8M+3q+uDlf8XDXtZj4JLhsisXRbRa72v5uTHD9VeT
	dL3OpYeEJmgNkxYUp9+2I1UX4t+c0vyL3z5Ru1l0jxUdxj91somukmyFtGHh6OzSfomIa4qF9X1
	5xl+j3+dot1o+E9boN7Xysw4neQoo9+8jR01Hp0ahc898Hwm48/syzA9yrgHMZ6RJGQv8R7Kv65
	kKhhJJGkdpqu28Yw==
X-Received: by 2002:a17:903:2307:b0:2ea:1b9b:b938 with SMTP id d9443c01a7336-2f4a93e33d1mr42226545ad.55.1797229732642;
        Sun, 13 Dec 2026 22:28:52 -0800 (PST)
X-Received: by 2002:a17:903:2307:b0:2ea:1b9b:b938 with SMTP id d9443c01a7336-2f4a93e33d1mr42226185ad.55.1797229732033;
        Sun, 13 Dec 2026 22:28:52 -0800 (PST)
Received: from hu-smankad-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm32635435ad.16.2026.12.13.22.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:28:51 -0800 (PST)
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Subject: [PATCH v5 0/2] Add fallback method to handle RPM notification in
 MPM driver
Date: Mon, 14 Dec 2026 11:58:40 +0530
Message-Id: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJiMH2sC/3XP20oDMRAG4FcpuTYlmRz1yvcQKTlM3GC3W5Mal
 LLvbraCemFuBv6B/xvmSiqWjJU87K6kYMs1L6ce1N2OhMmdXpDm2DMBBpppbqiXtE75tbjD8Tw
 fXIz50itUunsfLHiXEEkvnwum/HGDn557nnK9LOXzdqfxbftNGi5GZOOUURGtsjFB8D49LrXu3
 97dMSzzvO+DbHKDH40zroYadM0Fk7hjUWlhB5r4o8Hw3Sa6JkE6H2JIFuRAk78a53aoyU3TiNY
 ggDL6H21d1y9cn+t/rQEAAA==
X-Change-ID: 20260617-b4-shikra_lpm_addition-4a9bc82bafee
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
        Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797229724; l=3538;
 i=sneh.mankad@oss.qualcomm.com; s=20250818; h=from:subject:message-id;
 bh=xGoPykrT0Rx67Haw+PuLA87hh/kuDGhrN+3ex4vKzqQ=;
 b=Jq1t7rkX+5wYXwQsM4WIxfMldxeyFQXpv1GN8SdLOX/L4039FCtdFSR9KAtoaJLP0D51053OP
 Vg9wD0edxaEBtq5R4qkyVix9xVsHMuhmc5YaA5pRQqndzRGi3ogpYv1
X-Developer-Key: i=sneh.mankad@oss.qualcomm.com; a=ed25519;
 pk=sv57EGwdcfnp6xJmoBCIT1JFSqWI+gawRHkJWj/T2B0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX0acl/dhyrDtC
 Pn2By1fuDNDN86rcgtM0nv9sJcQjku0+dspGrYJGH56gjX+hB3LYQt1nrZkNm015Nd58DPn5nZ0
 IkZxj7nOUQv1ootEaC0Uy2CDFsbmGwFzOJ/1t4qqZsdGrsoVvUl9rlsGsoYO5+iDLXnchfSyEDl
 5P0JoAqrkd4bpIDpJMw5xWmI87GAYBdtkZ4ibv8xL+ydiSX1AiiF6FIzLMO17ZKvrcF9bnPepnO
 o0Cn2+ZpWp3sxxTuY4Mq0Wd6fGb1ZC/B+2QazVIWkx/CKrdJLFxH6DiAC33B8XFcE0Bu982ik24
 WyD/Qc4fIpicRzKFYoZBdB0a1x707l7i1bR4+ONBGxggBQV1Bm5oz12xC1Uy0fSHqyCo8Vv0bgz
 +hf3D5L/3/bt0GaF3szGAepFtZOBH239Q/XGv78Luk1ZalVn2qufAjGujobcj9FYVRMd7VGccEe
 YwMKFv1PcH2/PdwPKIA==
X-Proofpoint-ORIG-GUID: RmJGLNvh8ibZR4fNK4K7uaaj0K2UpYr_
X-Proofpoint-GUID: RmJGLNvh8ibZR4fNK4K7uaaj0K2UpYr_
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1f8ca5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=-g7Su3eQ9jgtFDl0TfQA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX/TDFgdK+NDjT
 YP+whzG5b1lqr7hZj3Cnl8Qa72jfpe3BqGvU6pYfOwFrTEhC1vwkxoJZV/qRPOvwHVE5Fe43TV3
 CPP9nijRAePxkjL148b36N7kZheF5Dw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_222855_736971_7F3B87C2 
X-CRM114-Status: GOOD (  18.96  )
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

Add idle states for CPUs and CPU cluster for Shikra.

[1] https://lore.kernel.org/all/20260909134240.685115374@linuxfoundation.org

Signed-off-by: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
---
Changes in v5:
- Handle a scenario where CPU has entered LPM before MPM driver registers
  for cpu_pm notifier.
- Link to v4: https://lore.kernel.org/r/20261118-b4-shikra_lpm_addition-v4-0-46ee87e22576@oss.qualcomm.com

Changes in v4:
- Some code correctness in the driver changes introduced.
- Link to v3: https://lore.kernel.org/r/20261027-b4-shikra_lpm_addition-v3-0-424abcdcf824@oss.qualcomm.com

Changes in v3:
- Skip timer programming for now till we add support to register MPM
  under CPU cluster power domain without blocking its idle states.
- Skip modifying DTs other than Shikra to prioritize Shikra LPM
  enablement.
- Move genPD/cpu_pm registration after mbox_request_channel().
- Link to v2: https://lore.kernel.org/r/20261015-b4-shikra_lpm_addition-v2-0-ac7f1a0d5638@oss.qualcomm.com

Changes in v2:
- Enable Shikra LPMs in the first patch, following patches concern
  MPM driver.
- Register with cpu_pm as a fallback to manage RPM notification.
- Move USECS_TO_CYCLES and xloops_to_cycles to common header delay.h.
- Reformat qcom_mpm_offset() as per feedback.
- Avoid deleting cluster_pd node in qrb2210-rb1.dts.
- Link to v1: https://lore.kernel.org/r/20260713-b4-shikra_lpm_addition-v1-0-3d858df2cbbf@oss.qualcomm.com

---
Sneh Mankad (2):
      irqchip: irq-qcom-mpm: Register MPM with cpu_pm for RPM notification
      arm64: dts: qcom: shikra: Add CPU idle states

 arch/arm64/boot/dts/qcom/shikra.dtsi |  93 +++++++++++++++++++++++++++-
 drivers/irqchip/irq-qcom-mpm.c       | 113 +++++++++++++++++++++++++++--------
 2 files changed, 180 insertions(+), 26 deletions(-)
---
base-commit: 7777cc195ca1301a28008ca5cdb98bdb2a9d0def
change-id: 20260617-b4-shikra_lpm_addition-4a9bc82bafee

Best regards,
-- 
Sneh Mankad <sneh.mankad@oss.qualcomm.com>


