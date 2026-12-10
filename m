Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE5E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eVNWo5Ma;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtuEa2hJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxC1HICX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ROmJkiwAICt5UVhNGr45+jmC1/aFibE0CzHQj7gFSO0=; b=eVNWo5MaAKbDn+
	oRFt3/SY5shCCZZALTaHizo6T1PoaJqJ7pV5qC8xXaLNJ9kxShf78otU+aSVDffPlcCaMxQKzxhZk
	bok7vPlw7TvtbD+Y3maojhspXUQ3glYdz6GiMOBDufjgjDHDFRB8yD+/XKGWzeP65ofeXIM6gnwa7
	LtnH5t6dTzp2xBCXdqKLbBZ6D0fwXzeDlhvHi6tXuV0aKBreYgoe1ZjatowoELIeQ5D42TDt8fEJo
	ZBQzyzk3u6yIuArf2sYxetpM1IniyWALxI4Yo8WVULTpH+a/yzfxOGZJpqeRedU0A7QT1izCe0O73
	eYPmlxFCkbi9eOL7nrnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcQI-0000000EnRc-3hKB;
	Thu, 10 Dec 2026 11:34:54 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcQG-0000000EnQ3-1W6D
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:34:53 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAK17k2669097
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:34:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ROmJkiwAICt
	5UVhNGr45+jmC1/aFibE0CzHQj7gFSO0=; b=VtuEa2hJJ4aYxWING7zkrYAYcDG
	haw5ECTOhFYtqrR3bu7EJQzHaU6BZG9LPvb2S5YxElo2Z82w2vOVI5yPi14GkUn6
	P7AvR7rpKV7q87F2Ks1uo/b6q5Y3vmaLSnEKFt5UISQGVdGp81hZbbZP72bcfw1m
	xnBf6IvBXkUz2yV4k2R1k5CnJxh84k+uVmc795p4PDS9ysqa6rPVBJrnL9MXSmoi
	Do+D8LdxWPP+gerJCQf0erurOMBCkacP1NRiL4/t+eWQVxu6asI9SbR0tHgrkY8h
	eIHbeZsvjIJ6h5y8OFsdhpIOC2wDTegEkjwKU4yFZDYAzhXBeI/eVLUh2cQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s07yc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:34:51 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f040c6e0ceso18811355ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902491; x=1797507291; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROmJkiwAICt5UVhNGr45+jmC1/aFibE0CzHQj7gFSO0=;
        b=hxC1HICXDDCOVnguvHN1iVNCaqoPjQgHVACtQD0ZqS9Nx/HR7uS06xUt5rQnlpURh1
         b0kp8SuIyPJhxFO+Ki995rF9p8nQ82BMJq31QwAi1muDhyVl/C8dlADW9i/M3fU0NfyR
         a8wBzhYS25pZwF1uFQHzOlH58L+Nv+PP/S4/Oh3w+oadFTzzvLJ5XOzzOBqO1qf8LoqI
         UZbwvNv6NfymYatWRWPRTua6Neq88nQmcCm0250K8+WQ7Zb6bvET/eaU0gcNzaarcBbG
         YHXUyZj/OZc3KJ6I5+ixog4Jd6L5y+/XxB6FyfOiMXuO4pifzMFI+CoPV/2bPw/5w2pG
         Vv0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902491; x=1797507291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROmJkiwAICt5UVhNGr45+jmC1/aFibE0CzHQj7gFSO0=;
        b=GC1VRsLZAeNnx3Sdky1gUIJUJ+9rAH2ArNZADh0AmgsmrZgXZ9y3sjBEhA/rn56tGE
         0OyM4eZWmb5xDoRz9Cam/yd1+20mecRMirq8EHV8ViwGHmPKZjNBuN6VCUEtQpdX6ioM
         Cdg8sPDC8ZdmMZ/lONGx8oKJRs93ug2z5mGizhQZARcN4v8FNQASgmsrXqkAWbL3fvbo
         JyptQh+yupTPxLuvppDo1stGMhsyEq7ggb2ShkWA7S0+UmM3J/oED9co9fDmr6tpbDGT
         eaPiYA/PiA71HJ+m/lm41BaCZbMidDTjiNQQ4QGi5DvKhC5b9dJP8AXI67dV4dkuW89F
         Gohw==
X-Forwarded-Encrypted: i=1; AL+hErFyG7tnyrE3Ek9Yo/+27pVcOnOcO99P9277MZGiskX302zUkkK9hUsJwJmFKyoLzHjPesC3mX6bpVtRkQvkdX3E@lists.infradead.org
X-Gm-Message-State: AB4q+uEAHebWqmFQdyYaxG1QGPuZkkBfWuS4e9PmbYAE36Hfykgk2VQ5
	QXkYc0lEFGHBMgzYtWU373dvri/4zkvvb/4eSOxK0fapN67KqzbAUHK4+YeYpkhLACuK9FdYMBD
	FieAnJv9GcPSyiVQnMj/dwYAgHAPsMdJ0p8hzymmy31o47m1TJy+R6vow1hpppygqgxGiQMXoRm
	fEiA==
X-Gm-Gg: AZFdTZeVRvzzpi/qt04bEudofBOHNx7MccwVosk1DBhuZ5Y6kslb9MZre2Aa5zdKd+2
	2N57HLlxMqnXi9q/zlUzdy6h3ajj/VWuzhI07rMjd0cCgK8SUHM0AfeXWb7e2UW7A6ZsU3g/f5V
	z1jj0hGjtGhrMgBVThxLHh53eAL6xYRk3Vt37X6+WwuvXQjT6WRifd/HA6iPXKzXVkWiAiX329A
	/xncsq6JOSofkrPPrPR7D/exwyD/79ACV52QL7mG/NJKQSKp1CYy1bmMrBAGvZhHRI2X5FtMNqj
	QncGKkXrLULt1IAAZM0+eeA6fpl+NDUqS5pk8i2UfIV0Eu7izu5UkqhNzy/TzJbIdM5u/qLBhVH
	bUBdymeue8bXtD3Oh5w4qhdOt1gfgMrlOpiruegETND5u2K9X3bzFWI/THkPIbd/3mqlwSnKG5n
	SdJ1VsvA==
X-Received: by 2002:a17:903:24c:b0:2ed:a66:cc7c with SMTP id d9443c01a7336-2f42c4354a6mr56112765ad.40.1796902491000;
        Thu, 10 Dec 2026 03:34:51 -0800 (PST)
X-Received: by 2002:a17:903:24c:b0:2ed:a66:cc7c with SMTP id d9443c01a7336-2f42c4354a6mr56110145ad.40.1796902483986;
        Thu, 10 Dec 2026 03:34:43 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:43 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 3/4] firmware: arm_scmi: Add SCMI protocol support for MPAM-Fb
Date: Thu, 10 Dec 2026 19:34:18 +0800
Message-ID: <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX0V3ahG6lC7/D
 CKYmEgWiO2dV1nRjeeVqKB0/+kRdzMv1MFaB/XUh+nbPNcc4icprH/x8vOLLwWc2IeIuNrQ9K8M
 0s9zBG2PeiJrnFgAgOy/ESNC9Q1G4tk6q49QPte9YESYcT96bhub3XGLqEV8MdQhM5Y1+hoD5PF
 Go+n5pI2vIE3S0YRN7tmsfAN8fVkUVEgcn2qgCiaVULLcjqWeVbOjSxYH1xSldF6vs011suQJnQ
 Lt+6mmj5Gb4YDoj3PuPtWgenUlVwzlWM5J1vkLW7X6KXWfCmcw+/LjdWa0cci/CODCQh/jgNUzD
 3oOAi4pdng7v4JZuKXG01khEgjdaj2rJR19qCnVsTzG15I8EGOTmdtJ7UZLps2ejjyhnZmGNRQc
 pS8i0bBqkokJriUeqxNpchLYueEL0BhWxDBUgn6iBT4aokaee0DEUj/AOew+GMicaXO8peAAOBq
 DjVEHLw9xX85gSUIkDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX/2OCitoopL57
 kuIk1epTVc6nQxyJOnvHACuCe/lxr6BoqkWD1ZSzy6yHKN4AkC5Trflw9EgdSCv32P95Ad1pXhf
 KNqQ5HjTncOw1mZuX3af//kQ5Qury/k=
X-Proofpoint-ORIG-GUID: BUyS66vqy2sGBWp-6I1fkzWxFIbC8L8D
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a8e5b cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=7CQSdrXTAAAA:8
 a=EUspDBNiAAAA:8 a=mDgyuMNKrUwgEm03uIUA:9 a=GvdueXVYPmCkWapjIL-Q:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: BUyS66vqy2sGBWp-6I1fkzWxFIbC8L8D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1011 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033452_408241_82EAB9F5 
X-CRM114-Status: GOOD (  29.32  )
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

From: James Morse <james.morse@arm.com>

The Arm MPAM Firmware-backed (Fb) Profile describes an SCMI based
protocol to access "Memory System Components" (MSCs) in a "Memory System
Resource Partitioning And Monitoring" (MPAM) enabled system.

Add SCMI protocol support for MPAM-Fb MSCs. Implement the
MPAM_MSC_READ and MPAM_MSC_WRITE commands used by the MPAM driver to
access MSC registers through the SCMI channel. Only version 1.x of the
protocol is supported, as the message layout is only defined for that
version. The version advertised by the platform is checked, as the core
falls back to the version supported by the driver when it can't
negotiate a version with a platform advertising a newer one.

Signed-off-by: Andre Przywara <andre.przywara@arm.com>
Signed-off-by: James Morse <james.morse@arm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
Huang Yiwei: reworked to provide typed msc_read() and msc_write()
operations that build the MPAM-Fb payload in the protocol, instead of a
generic message transfer operation.

 drivers/firmware/arm_scmi/Makefile    |   2 +-
 drivers/firmware/arm_scmi/driver.c    |   2 +
 drivers/firmware/arm_scmi/mpam.c      | 157 ++++++++++++++++++++++++++
 drivers/firmware/arm_scmi/protocols.h |   1 +
 include/linux/scmi_protocol.h         |  16 +++
 5 files changed, 177 insertions(+), 1 deletion(-)
 create mode 100644 drivers/firmware/arm_scmi/mpam.c

diff --git a/drivers/firmware/arm_scmi/Makefile b/drivers/firmware/arm_scmi/Makefile
index 780cd62b2f78..caa61f16d12f 100644
--- a/drivers/firmware/arm_scmi/Makefile
+++ b/drivers/firmware/arm_scmi/Makefile
@@ -8,7 +8,7 @@ scmi-driver-$(CONFIG_ARM_SCMI_RAW_MODE_SUPPORT) += raw_mode.o
 scmi-transport-$(CONFIG_ARM_SCMI_HAVE_SHMEM) = shmem.o
 scmi-transport-$(CONFIG_ARM_SCMI_HAVE_MSG) += msg.o
 scmi-protocols-y := base.o clock.o perf.o power.o reset.o sensors.o system.o voltage.o powercap.o
-scmi-protocols-y += pinctrl.o
+scmi-protocols-y += pinctrl.o mpam.o
 scmi-module-objs := $(scmi-driver-y) $(scmi-protocols-y) $(scmi-transport-y)
 
 obj-$(CONFIG_ARM_SCMI_PROTOCOL) += transports/
diff --git a/drivers/firmware/arm_scmi/driver.c b/drivers/firmware/arm_scmi/driver.c
index b753a02f1358..490f68926ae3 100644
--- a/drivers/firmware/arm_scmi/driver.c
+++ b/drivers/firmware/arm_scmi/driver.c
@@ -3629,6 +3629,7 @@ static int __init scmi_driver_init(void)
 	scmi_system_register();
 	scmi_powercap_register();
 	scmi_pinctrl_register();
+	scmi_mpam_register();
 
 	return platform_driver_register(&scmi_driver);
 }
@@ -3647,6 +3648,7 @@ static void __exit scmi_driver_exit(void)
 	scmi_system_unregister();
 	scmi_powercap_unregister();
 	scmi_pinctrl_unregister();
+	scmi_mpam_unregister();
 
 	platform_driver_unregister(&scmi_driver);
 
diff --git a/drivers/firmware/arm_scmi/mpam.c b/drivers/firmware/arm_scmi/mpam.c
new file mode 100644
index 000000000000..16e357478ad5
--- /dev/null
+++ b/drivers/firmware/arm_scmi/mpam.c
@@ -0,0 +1,157 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * System Control and Management Interface (SCMI) MPAM Protocol
+ *
+ * Copyright (C) 2024 ARM Ltd.
+ */
+
+#include <linux/module.h>
+#include <linux/scmi_protocol.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+
+#include "protocols.h"
+
+#define SCMI_PROTOCOL_SUPPORTED_VERSION		0x10000
+
+enum scmi_mpam_protocol_cmd {
+	MPAM_MSC_READ = 0x4,
+	MPAM_MSC_WRITE = 0x5,
+};
+
+struct scmi_msg_mpam_msc_read {
+	__le32 msc_id;
+	__le32 flags;
+	__le32 reg;
+};
+
+struct scmi_msg_mpam_msc_write {
+	__le32 msc_id;
+	__le32 flags;
+	__le32 reg;
+	__le32 value;
+};
+
+static int scmi_mpam_msc_read(const struct scmi_protocol_handle *ph,
+			      u32 msc_id, u32 reg, u32 *value)
+{
+	struct scmi_msg_mpam_msc_read *msg;
+	struct scmi_xfer *t;
+	int ret;
+
+	ret = ph->xops->xfer_get_init(ph, MPAM_MSC_READ, sizeof(*msg),
+				      sizeof(__le32), &t);
+	if (ret)
+		return ret;
+
+	msg = t->tx.buf;
+	*msg = (struct scmi_msg_mpam_msc_read) {
+		.msc_id = cpu_to_le32(msc_id),
+		.flags = 0,
+		.reg = cpu_to_le32(reg),
+	};
+
+	ret = ph->xops->do_xfer(ph, t);
+	if (ret)
+		goto put_xfer;
+
+	if (t->rx.len < sizeof(__le32)) {
+		ret = -EPROTO;
+		goto put_xfer;
+	}
+
+	*value = get_unaligned_le32(t->rx.buf);
+
+put_xfer:
+	ph->xops->xfer_put(ph, t);
+
+	return ret;
+}
+
+static int scmi_mpam_msc_write(const struct scmi_protocol_handle *ph,
+			       u32 msc_id, u32 reg, u32 value)
+{
+	struct scmi_msg_mpam_msc_write *msg;
+	struct scmi_xfer *t;
+	int ret;
+
+	ret = ph->xops->xfer_get_init(ph, MPAM_MSC_WRITE, sizeof(*msg), 0, &t);
+	if (ret)
+		return ret;
+
+	msg = t->tx.buf;
+	*msg = (struct scmi_msg_mpam_msc_write) {
+		.msc_id = cpu_to_le32(msc_id),
+		.flags = 0,
+		.reg = cpu_to_le32(reg),
+		.value = cpu_to_le32(value),
+	};
+
+	ret = ph->xops->do_xfer(ph, t);
+
+	ph->xops->xfer_put(ph, t);
+
+	return ret;
+}
+
+static const struct scmi_mpam_proto_ops mpam_proto_ops = {
+	.msc_read = scmi_mpam_msc_read,
+	.msc_write = scmi_mpam_msc_write,
+};
+
+static int scmi_mpam_protocol_init(const struct scmi_protocol_handle *ph)
+{
+	struct scmi_xfer *t;
+	u32 version;
+	int ret;
+
+	/*
+	 * The core falls back to the version supported by this driver when it
+	 * can't negotiate a version with a platform advertising a newer one,
+	 * and ph->version then hides the advertised version. Backward
+	 * compatibility is not assured, so check the version advertised by the
+	 * platform instead.
+	 */
+	ret = ph->xops->xfer_get_init(ph, PROTOCOL_VERSION, 0, sizeof(__le32), &t);
+	if (ret)
+		return ret;
+
+	ret = ph->xops->do_xfer(ph, t);
+	if (ret)
+		goto put_xfer;
+
+	if (t->rx.len < sizeof(__le32)) {
+		ret = -EPROTO;
+		goto put_xfer;
+	}
+
+	version = get_unaligned_le32(t->rx.buf);
+
+put_xfer:
+	ph->xops->xfer_put(ph, t);
+	if (ret)
+		return ret;
+
+	dev_dbg(ph->dev, "MPAM Version %d.%d\n",
+		PROTOCOL_REV_MAJOR(version), PROTOCOL_REV_MINOR(version));
+
+	/* The message layout is only defined for version 1.x */
+	if (PROTOCOL_REV_MAJOR(version) != 1) {
+		dev_err(ph->dev, "Unsupported MPAM protocol version %d.%d\n",
+			PROTOCOL_REV_MAJOR(version),
+			PROTOCOL_REV_MINOR(version));
+		return -EOPNOTSUPP;
+	}
+
+	return 0;
+}
+
+static const struct scmi_protocol scmi_mpam = {
+	.id = SCMI_PROTOCOL_MPAM,
+	.owner = THIS_MODULE,
+	.instance_init = &scmi_mpam_protocol_init,
+	.ops = &mpam_proto_ops,
+	.supported_version = SCMI_PROTOCOL_SUPPORTED_VERSION,
+};
+
+DEFINE_SCMI_PROTOCOL_REGISTER_UNREGISTER(mpam, scmi_mpam)
diff --git a/drivers/firmware/arm_scmi/protocols.h b/drivers/firmware/arm_scmi/protocols.h
index 8583159059e6..5de22e49f92a 100644
--- a/drivers/firmware/arm_scmi/protocols.h
+++ b/drivers/firmware/arm_scmi/protocols.h
@@ -394,5 +394,6 @@ DECLARE_SCMI_REGISTER_UNREGISTER(sensors);
 DECLARE_SCMI_REGISTER_UNREGISTER(voltage);
 DECLARE_SCMI_REGISTER_UNREGISTER(system);
 DECLARE_SCMI_REGISTER_UNREGISTER(powercap);
+DECLARE_SCMI_REGISTER_UNREGISTER(mpam);
 
 #endif /* _SCMI_PROTOCOLS_H */
diff --git a/include/linux/scmi_protocol.h b/include/linux/scmi_protocol.h
index 3f7cc35eb861..2f50481efc72 100644
--- a/include/linux/scmi_protocol.h
+++ b/include/linux/scmi_protocol.h
@@ -885,6 +885,21 @@ struct scmi_notify_ops {
 					 struct notifier_block *nb);
 };
 
+/**
+ * struct scmi_mpam_proto_ops - operations provided by SCMI MPAM Protocol
+ *
+ * @msc_read: read the 32-bit MSC register at offset @reg of the MSC
+ *	      identified by @msc_id.
+ * @msc_write: write @value to the 32-bit MSC register at offset @reg of the
+ *	       MSC identified by @msc_id.
+ */
+struct scmi_mpam_proto_ops {
+	int (*msc_read)(const struct scmi_protocol_handle *ph, u32 msc_id,
+			u32 reg, u32 *value);
+	int (*msc_write)(const struct scmi_protocol_handle *ph, u32 msc_id,
+			 u32 reg, u32 value);
+};
+
 /**
  * struct scmi_handle - Handle returned to ARM SCMI clients for usage.
  *
@@ -934,6 +949,7 @@ enum scmi_std_protocol {
 	SCMI_PROTOCOL_VOLTAGE = 0x17,
 	SCMI_PROTOCOL_POWERCAP = 0x18,
 	SCMI_PROTOCOL_PINCTRL = 0x19,
+	SCMI_PROTOCOL_MPAM = 0x1a,
 	SCMI_PROTOCOL_TELEMETRY = 0x1B,
 };
 
-- 
2.43.0


