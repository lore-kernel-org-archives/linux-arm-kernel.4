Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD45606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YAvo0gpa;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGI99EE0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cQ8EDi/i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mdKxLwz5zAK7aqcSBwVWMj5SvKj0gLy2PM/OIBmW2IU=; b=YAvo0gparkuyqj
	STndvvNJ76q6oT/riLgU/7tbRIr2GVPz2g3hbrtbVdCqlkvWjU7v5qH2bU7DDh5V+wHa7Kdy06K6U
	24GR7HOi/doWt1rIqqGPA7hrnV71XVdKEOy3K/LImj81WgYszT8HxVgDiPf/kVXmV6BXU/n5F/tU3
	o5IH/dF2HNBquwoUj8F7443qbjy0sGyPMEqA4cA0Fb2nk7cj1Z5CgCxcE4lp0NDQpbrJyAtPkMlhD
	TYBkONg1pyIRe9NpW7MxlGQKtTfZk9gYxOSuZR0uRx8TFJnk/8yJ9f8PF7n3ArB0ei6o239XrxVOu
	llcatAX2dO1pofeFDCSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcQN-0000000EnUG-0b9D;
	Thu, 10 Dec 2026 11:34:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcQJ-0000000EnSA-3lH5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:34:57 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA692bu4012926
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:34:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mdKxLwz5zAK
	7aqcSBwVWMj5SvKj0gLy2PM/OIBmW2IU=; b=YGI99EE08h6kx7JW5e+SsGqOuhC
	51PRpCUOHwMLKaEq7LRXiNmkUcIZjd+gSbdxK+XcUad7ICx/gvsYXxnkeg6QSbup
	IZ1b/LqP3jF7rjYofHNOy1qvKq/rhUNuGkVcgpI8wr+Z0EWG+PpoOei4Gvpqo/+C
	Tn4175+g/s1d1KjUVbvf6MK4i8Iic6l6kTGcd89uLqmKILIbbprZdbV7YuWl5Tq5
	9uFwvIBBZtTJY1IG7eKFKiMSrVOz/9YO1/VNjWOSO50kyBlil0+bdpwovYdcfXbg
	aAz0pqZU/ABa3jP0fMlZ+mV5d26pP8B53KnpbCPALPGVX67pEDha/QeYTSQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje961e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:34:55 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1405fb451so1294893a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902495; x=1797507295; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdKxLwz5zAK7aqcSBwVWMj5SvKj0gLy2PM/OIBmW2IU=;
        b=cQ8EDi/ibmhjkPu422umC/vG8qnfjqJCURbyi+T+Hw5H5lfeiCeXmHAKIxgkG0yiHq
         dInWKxRuPSWdXh5OwNYZWum1/uQq9oGIFKu3bYg7RZ4RcGEd6udfc6EUxD/QGcJFYct9
         yBW0yjcBqdmS37NyPDEji1+2QDems1lC5iSApmIivz75LG522Kg65V4krsGwjdceRN8k
         mc1d8lL+OUpZJzlHSOXcyUJBCT/P2FGQFsFtmv2ZqKv2eA2NDGerktqsck8T8f7qtfpZ
         Cx8JQ8k5a8aEzCdqzK0b9bmGyYYUS+IfSvvQmpQ9d9mPyKIMUBMkrGE7sMHto8mPEyj2
         EL9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902495; x=1797507295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdKxLwz5zAK7aqcSBwVWMj5SvKj0gLy2PM/OIBmW2IU=;
        b=BWMN+9NSrvV3jsbDMbB80k9llL8kXe8SQnZA1XlnU8PC4aoZQSnxqsjLoQWrPggsIS
         YJ0lJoNznEQi7bmZ1E92gZ8XbtaDpwOsjCpkl/eXF6CcEr+baLTQLPHoo2XlAohBM8mW
         Pkr84vNOdP4074iOv4mY0neSY5Z/5Tmjpy/P0HotOreQcMZqYFy77sYHuJHL4Pn6ZZ6H
         Fxajgnw6CwwzeXIanY7+Kt3CEU4IuoCUVwsw/FWIY43s5RxziYPPNFbfoBuCNA/n1x9n
         M35ILcefsvsJq3JwnIshE78zIyGN8TvHZDxlbMTeCNFpi4ldKcVAoSdUi/zbbNvj68lK
         TRBQ==
X-Forwarded-Encrypted: i=1; AL+hErF17Vb1gFujtknG0CYwXqIwQ/qe0ZUl7QRniXLuiAh3of0tS7jmlHppfrnKwHAyIaibFfImbsDBZNGAIUR5o7af@lists.infradead.org
X-Gm-Message-State: AB4q+uGdc01Jn5mL2EsS//pRlytmz8s1/753hU2XtUNGA42v5lmAonwl
	f7JuKEdAAVTc4iIwEWtkY8kIStw6SGUYOlCUGCap3u3ID7baX//zgQjjtqWSv5BoS5sllAwqKOC
	sg/b5DQtzYyiA+jZU+eJnPrXfDdNUE/bmS8bxiNj2+wnyvnaW4yCOPDbRLJNWASD/ptCFskRVJN
	ITNw==
X-Gm-Gg: AZFdTZc+68rxeisxKkRvRWnldVnnNImGEKupE0f14Lxl5Xysy/hHTfD9TQseszzcqbH
	0L0h4B7yL+SIjUYyi35RPzB82zAnhwn7NWgIn+w0NPL8UYlrKlZC5Fr/vKCWlzOVEodw6W9HOTM
	RVuViwqZ7SBFkdcEEukB3kBzh0Kts0puqzIejTOVkwMrq2qT/nxvp+GCtBoIjTxXPKo0fD9ghLe
	93urp6X/cBXGFtcOUlFGmB1vbhBrFt6ZdetmY26/Hw2mWGMhwbh4sIjgDKRz1DYA/XztVukxPUn
	m33H86HfuOPVOPbLNw287AwQNsCEE2qkkOYtpMVEVPOWcejTCeSs4Ex3akcv3jlkLMbfAFnq0MA
	LujdMJ21UWwfIXvmFiZsqNYnWfs6VbYhb4oeQ6KhoKOGHgigE4iMbt0u6cMP8rA+iy31yFkGg5G
	dq/9kNtA==
X-Received: by 2002:a17:902:cece:b0:2f0:8d8b:655d with SMTP id d9443c01a7336-2f42c56b08cmr52973695ad.58.1796902494598;
        Thu, 10 Dec 2026 03:34:54 -0800 (PST)
X-Received: by 2002:a17:902:cece:b0:2f0:8d8b:655d with SMTP id d9443c01a7336-2f42c56b08cmr52973405ad.58.1796902494050;
        Thu, 10 Dec 2026 03:34:54 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:53 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 4/4] arm_mpam: Add MPAM-Fb over SCMI transport
Date: Thu, 10 Dec 2026 19:34:19 +0800
Message-ID: <20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a8e5f cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=BeTa6czRT2U7FhFQN7kA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: epG36jrgzuD8PiaNg3hg0h94kDLtbVxg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX0laCARKyBnk0
 YdJIdcRnX4ALnSwseqFWqSlNCGhhi1He2sSE6SSVqb4F76Pfx7+hZumXRd/HaYyiR327xG2zwky
 uqo7cBug7BwW59wAzf/7L3s39MkHVB7n4ContTJNP5wSqbj6iQjskONXJJP9LILA1t22MDhwTD0
 VFWASxYA9fOT/lI7OThucMtLmz12PaefVj8qhhZR+nBfhD0gsD3GMYJ5k3NRoxYp3G47FVVRTbv
 HoTu/pNNkbWoa8j8J+4umv7aJ0qPsiGLUzpMMhXML68tkUyH+cGjnILeRQJ9vBy3snX0PuHGFZF
 TSKj7cAu72WTgNvaUg28fXuP9hJVe7r2PkQ23BuOEy+W7n/SymJelC/xrrA5Qs/QhwsUFiTfiuM
 K9kk/QzrE/fm7SIBzKiQUCBdjx2cAzk2ntllGhIYAo1dKyfHVw3ff+orcHM4kAk4gaEcOY/Buid
 QqUzgrnrxaf5jjiZg1w==
X-Proofpoint-GUID: epG36jrgzuD8PiaNg3hg0h94kDLtbVxg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXx38ittNAoPBC
 x0pDEaLcCbWlip6LM6eODIjaujbpNlX/OLhPaXgKbtom2KbvNosgmH/+7w5RoYB3D4YDmZ0NFTn
 +0inutfdIvSjPM1spFLCq2i0ZbqO8vU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033456_015266_F4E430A5 
X-CRM114-Status: GOOD (  27.94  )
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

Add support for MPAM-Fb MSCs whose registers are accessed through an
SCMI MPAM protocol instance.

Register an SCMI driver for the MPAM protocol and associate an MSC's
'arm,mpam-fb' property with the matching SCMI instance. Defer MSC probing
until that instance is available, and create a device link to order MSC
removal before the SCMI device is removed.

Route register accesses for SCMI-backed MSCs through the SCMI protocol,
while retaining the existing PCC path for ACPI-described MSCs. Errors
are handled the same way as for PCC, by disabling MPAM.

As the MPAM driver is always built-in, MPAM-Fb over SCMI is only
available when the SCMI core is built-in too.

Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
 drivers/resctrl/mpam_devices.c  |  39 +++++++--
 drivers/resctrl/mpam_fb.c       | 145 ++++++++++++++++++++++++++++++--
 drivers/resctrl/mpam_internal.h |  23 +++++
 include/linux/arm_mpam.h        |   1 +
 4 files changed, 194 insertions(+), 14 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 91ccad78c877..444b31353fc3 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -472,7 +472,7 @@ static void mpam_assert_partid_sizes_fixed(void)
 static int __mpam_read_reg(struct mpam_msc *msc, u16 reg, u32 *res)
 {
 
-	if (msc->iface == MPAM_IFACE_PCC)
+	if (mpam_is_fb(msc))
 		return mpam_fb_send_read_request(msc, reg, res);
 
 	WARN_ON_ONCE(!cpumask_test_cpu(smp_processor_id(), &msc->accessibility));
@@ -493,7 +493,7 @@ static inline int _mpam_read_partsel_reg(struct mpam_msc *msc, u16 reg,
 static int __mpam_write_reg(struct mpam_msc *msc, u16 reg, u32 val)
 {
 
-	if (msc->iface == MPAM_IFACE_PCC)
+	if (mpam_is_fb(msc))
 		return mpam_fb_send_write_request(msc, reg, val);
 
 	WARN_ON_ONCE(!cpumask_test_cpu(smp_processor_id(), &msc->accessibility));
@@ -2688,10 +2688,12 @@ static struct mpam_msc *do_mpam_msc_drv_probe(struct platform_device *pdev)
 	if (err)
 		return ERR_PTR(err);
 
-	if (device_property_read_u32(dev, "pcc-channel", &pcc_subspace_id))
-		msc->iface = MPAM_IFACE_MMIO;
-	else
+	if (!device_property_read_u32(dev, "pcc-channel", &pcc_subspace_id))
 		msc->iface = MPAM_IFACE_PCC;
+	else if (of_property_present(dev->of_node, "arm,mpam-fb"))
+		msc->iface = MPAM_IFACE_SCMI;
+	else
+		msc->iface = MPAM_IFACE_MMIO;
 
 	/* Lock type depends on MSC interface used */
 	err = mpam_mon_sel_lock_init(dev, msc);
@@ -2736,6 +2738,23 @@ static struct mpam_msc *do_mpam_msc_drv_probe(struct platform_device *pdev)
 					     &mpam_fb_msc_id))
 			mpam_fb_msc_id = msc->id;
 		msc->fb_id = mpam_fb_msc_id;
+	} else if (msc->iface == MPAM_IFACE_SCMI) {
+		struct of_phandle_args fb_args;
+
+		err = of_parse_phandle_with_fixed_args(dev->of_node, "arm,mpam-fb",
+						       1, 0, &fb_args);
+		if (err) {
+			dev_err(dev, "Invalid arm,mpam-fb property\n");
+			return ERR_PTR(err);
+		}
+
+		err = mpam_fb_scmi_connect(msc, fb_args.np);
+		of_node_put(fb_args.np);
+		if (err)
+			return ERR_PTR(dev_err_probe(dev, err,
+						     "Failed to connect to MPAM-Fb SCMI agent\n"));
+
+		msc->fb_id = fb_args.args[0];
 	} else {
 		return ERR_PTR(-EINVAL);
 	}
@@ -3698,8 +3717,16 @@ static int __init mpam_msc_driver_init(void)
 		return -EINVAL;
 	}
 
-	if (acpi_disabled)
+	if (acpi_disabled) {
+		int err = mpam_fb_scmi_init();
+
+		/* Only MSCs using MPAM-Fb over SCMI depend on this */
+		if (err)
+			pr_warn("Failed to register MPAM-Fb SCMI driver: %d\n",
+				err);
+
 		mpam_dt_create_foundling_msc();
+	}
 
 	return platform_driver_register(&mpam_msc_driver);
 }
diff --git a/drivers/resctrl/mpam_fb.c b/drivers/resctrl/mpam_fb.c
index 54834052cbde..b7aa64826077 100644
--- a/drivers/resctrl/mpam_fb.c
+++ b/drivers/resctrl/mpam_fb.c
@@ -3,10 +3,13 @@
 
 #include <linux/arm_mpam.h>
 #include <linux/cleanup.h>
+#include <linux/device.h>
 #include <linux/errno.h>
+#include <linux/list.h>
 #include <linux/mailbox_client.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/scmi_protocol.h>
 #include <linux/types.h>
 
 #include <acpi/pcc.h>
@@ -129,8 +132,8 @@ static void mpam_fb_build_write_message(int msc_fb_id, int reg, u32 val,
 	writel_relaxed(val, &payload->value);
 }
 
-static int mpam_fb_send_request(struct mpam_msc *msc, u32 msc_fb_id,
-				u16 reg, u32 *result, int mpam_fb_command)
+static int mpam_fb_pcc_send_request(struct mpam_msc *msc, u32 msc_fb_id,
+				    u16 reg, u32 *result, int mpam_fb_command)
 {
 	unsigned int token = atomic_inc_return(&mpam_fb_token);
 	struct acpi_pcct_ext_pcc_shared_memory __iomem *pcc_shmem;
@@ -209,16 +212,142 @@ static int mpam_fb_send_request(struct mpam_msc *msc, u32 msc_fb_id,
 	return -EIO;
 }
 
+#if IS_REACHABLE(CONFIG_ARM_SCMI_PROTOCOL)
+/* An SCMI MPAM protocol instance, which may serve multiple MSCs */
+struct mpam_fb_scmi_agent {
+	struct list_head			agents;
+	struct scmi_device			*sdev;
+	struct scmi_protocol_handle		*ph;
+	const struct scmi_mpam_proto_ops	*ops;
+};
+
+static DEFINE_MUTEX(scmi_agent_list_lock);
+static LIST_HEAD(scmi_agent_list);
+
+static int mpam_fb_scmi_send_request(struct mpam_msc *msc, u16 reg,
+				     u32 *result, int mpam_fb_command)
+{
+	struct mpam_fb_scmi_agent *agent = msc->scmi_agent;
+	int ret;
+
+	/* The SCMI core provides the message header, token and serialisation */
+	if (mpam_fb_command == MPAM_MSC_READ_CMD)
+		ret = agent->ops->msc_read(agent->ph, msc->fb_id, reg, result);
+	else
+		ret = agent->ops->msc_write(agent->ph, msc->fb_id, reg, *result);
+	if (ret) {
+		mpam_fb_disable_mpam(ret, 0);
+
+		/* See mpam_fb_pcc_send_request() */
+		return -EIO;
+	}
+
+	return 0;
+}
+
+int mpam_fb_scmi_connect(struct mpam_msc *msc, struct device_node *np)
+{
+	struct mpam_fb_scmi_agent *agent;
+
+	guard(mutex)(&scmi_agent_list_lock);
+
+	list_for_each_entry(agent, &scmi_agent_list, agents) {
+		if (agent->sdev->dev.of_node != np)
+			continue;
+
+		/*
+		 * The MSC holds a reference to the agent, make sure the MSC
+		 * is unbound before the SCMI device goes away.
+		 */
+		if (!device_link_add(&msc->pdev->dev, &agent->sdev->dev,
+				     DL_FLAG_AUTOREMOVE_CONSUMER))
+			return -ENODEV;
+
+		msc->scmi_agent = agent;
+
+		return 0;
+	}
+
+	return -EPROBE_DEFER;
+}
+
+static int mpam_fb_scmi_probe(struct scmi_device *sdev)
+{
+	const struct scmi_handle *handle = sdev->handle;
+	struct mpam_fb_scmi_agent *agent;
+
+	if (!handle)
+		return -ENODEV;
+
+	agent = devm_kzalloc(&sdev->dev, sizeof(*agent), GFP_KERNEL);
+	if (!agent)
+		return -ENOMEM;
+
+	agent->ops = handle->devm_protocol_get(sdev, SCMI_PROTOCOL_MPAM,
+					       &agent->ph);
+	if (IS_ERR(agent->ops))
+		return PTR_ERR(agent->ops);
+
+	agent->sdev = sdev;
+	dev_set_drvdata(&sdev->dev, agent);
+
+	guard(mutex)(&scmi_agent_list_lock);
+	list_add_tail(&agent->agents, &scmi_agent_list);
+
+	return 0;
+}
+
+static void mpam_fb_scmi_remove(struct scmi_device *sdev)
+{
+	struct mpam_fb_scmi_agent *agent = dev_get_drvdata(&sdev->dev);
+
+	guard(mutex)(&scmi_agent_list_lock);
+	list_del(&agent->agents);
+}
+
+static const struct scmi_device_id mpam_fb_scmi_id_table[] = {
+	{ SCMI_PROTOCOL_MPAM, "mpam" },
+	{ }
+};
+
+static struct scmi_driver mpam_fb_scmi_driver = {
+	.name = "mpam-fb-scmi",
+	.probe = mpam_fb_scmi_probe,
+	.remove = mpam_fb_scmi_remove,
+	.id_table = mpam_fb_scmi_id_table,
+};
+
+int mpam_fb_scmi_init(void)
+{
+	return scmi_register(&mpam_fb_scmi_driver);
+}
+#else
+static int mpam_fb_scmi_send_request(struct mpam_msc *msc, u16 reg,
+				     u32 *result, int mpam_fb_command)
+{
+	return -ENODEV;
+}
+#endif /* CONFIG_ARM_SCMI_PROTOCOL */
+
+static int mpam_fb_send_request(struct mpam_msc *msc, u16 reg, u32 *result,
+				int mpam_fb_command)
+{
+	if (msc->iface == MPAM_IFACE_SCMI)
+		return mpam_fb_scmi_send_request(msc, reg, result,
+						 mpam_fb_command);
+
+	return mpam_fb_pcc_send_request(msc, msc->fb_id, reg, result,
+					mpam_fb_command);
+}
+
 int mpam_fb_send_read_request(struct mpam_msc *msc, u16 reg, u32 *result)
 {
-	return mpam_fb_send_request(msc, msc->fb_id, reg, result,
-				    MPAM_MSC_READ_CMD);
+	return mpam_fb_send_request(msc, reg, result, MPAM_MSC_READ_CMD);
 }
 
 int mpam_fb_send_write_request(struct mpam_msc *msc, u16 reg, u32 value)
 {
-	return mpam_fb_send_request(msc, msc->fb_id, reg, &value,
-				    MPAM_MSC_WRITE_CMD);
+	return mpam_fb_send_request(msc, reg, &value, MPAM_MSC_WRITE_CMD);
 }
 
 /* We only support MPAM-Fb protocol version 1.x */
@@ -227,8 +356,8 @@ int mpam_fb_check_protocol_version(struct mpam_msc *msc)
 	u32 version;
 	int ret;
 
-	ret = mpam_fb_send_request(msc, 0, 0, &version,
-				   MPAM_PROTOCOL_VERSION_CMD);
+	ret = mpam_fb_pcc_send_request(msc, 0, 0, &version,
+				       MPAM_PROTOCOL_VERSION_CMD);
 	if (ret)
 		return ret;
 
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index cd122f308eab..cedcc1833f42 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -22,6 +22,7 @@
 
 #define MPAM_MSC_MAX_NUM_RIS	16
 
+struct device_node;
 struct platform_device;
 
 #ifdef CONFIG_MPAM_KUNIT_TEST
@@ -67,6 +68,8 @@ struct mpam_pcc_chan {
 	int			subspace_id;
 };
 
+struct mpam_fb_scmi_agent;
+
 struct mpam_msc {
 	/* member of mpam_all_msc */
 	struct list_head	all_msc_list;
@@ -77,6 +80,7 @@ struct mpam_msc {
 	/* Not modified after mpam_is_enabled() becomes true */
 	enum mpam_msc_iface	iface;
 	struct mpam_pcc_chan	*pcc_chan;
+	struct mpam_fb_scmi_agent *scmi_agent;
 	int			fb_id;
 	u32			nrdy_usec;
 	cpumask_t		accessibility;
@@ -154,6 +158,12 @@ struct mpam_msc {
 	struct mpam_garbage	garbage;
 };
 
+/* MSCs whose registers are accessed through the MPAM-Fb firmware protocol. */
+static inline bool mpam_is_fb(struct mpam_msc *msc)
+{
+	return msc->iface == MPAM_IFACE_PCC || msc->iface == MPAM_IFACE_SCMI;
+}
+
 /* Returning false here means accesses to mon_sel must fail and report an error. */
 static inline bool __must_check mpam_mon_sel_lock(struct mpam_msc *msc)
 {
@@ -542,6 +552,19 @@ int mpam_fb_send_write_request(struct mpam_msc *msc, u16 reg, u32 value);
 int mpam_fb_check_protocol_version(struct mpam_msc *msc);
 int mpam_fb_check_shared_buffer_size(struct mpam_msc *msc);
 
+#if IS_REACHABLE(CONFIG_ARM_SCMI_PROTOCOL)
+int mpam_fb_scmi_init(void);
+int mpam_fb_scmi_connect(struct mpam_msc *msc, struct device_node *np);
+#else
+/* The MPAM driver is built-in, a modular SCMI core can't be used */
+static inline int mpam_fb_scmi_init(void) { return 0; }
+static inline int mpam_fb_scmi_connect(struct mpam_msc *msc,
+				       struct device_node *np)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
 /*
  * MPAM MSCs have the following register layout. See:
  * Arm Memory System Resource Partitioning and Monitoring (MPAM) System
diff --git a/include/linux/arm_mpam.h b/include/linux/arm_mpam.h
index 002f56e15362..a20ae1625a96 100644
--- a/include/linux/arm_mpam.h
+++ b/include/linux/arm_mpam.h
@@ -13,6 +13,7 @@ struct mpam_msc;
 enum mpam_msc_iface {
 	MPAM_IFACE_MMIO,	/* a real MPAM MSC */
 	MPAM_IFACE_PCC,		/* using the MPAM-Fb firmware redirection */
+	MPAM_IFACE_SCMI,	/* using MPAM-Fb over an SCMI transport */
 };
 
 enum mpam_class_types {
-- 
2.43.0


