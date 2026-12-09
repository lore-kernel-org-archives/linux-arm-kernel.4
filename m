Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EFA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fHJW/U+R;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPDa7LzU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zI9g17loengOn3z+P+ZTrgeodajEyHUCLbSJC4jcITo=; b=fHJW/U+RTGWvt0COQHa1INLiNX
	2uDARIOhKJVdimCLEoUzth4YaLQrG9H7PRgDO1Oxvvp6+nZR0vHPCR+EKjq3Lhx0wVJE6F4tmYmQI
	PMs7HDY7MpbqQUeT5OlRtqGzK26XNZngO16M/iKR0AufmH1VJug/cWkxvw/kHlF20GrzwG2gHy8Wa
	OuzhuolEgt6p3kF4ARWldHOlH5uW39KObXR2fMNI3pymuqvuqoF4jdDFVWmolQofv0DTVbNYdQ1RU
	3p+Vuo3ubmaLq51mRrQ5kjqlctGHWg2f402QYkCle6kD+bd0Xh/FDS7MR1+cyvNwXrmH0pCVpZv1g
	5wHrbfAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNE7-0000000D57j-0w3N;
	Wed, 09 Dec 2026 19:21:19 +0000
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNE4-0000000D57O-2N76
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:21:17 +0000
Received: by mail-yw1-x1131.google.com with SMTP id 00721157ae682-8b0d126f631so12427327b3.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844075; x=1797448875; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zI9g17loengOn3z+P+ZTrgeodajEyHUCLbSJC4jcITo=;
        b=RPDa7LzUV4V8qC0uS6atCWw950cHpOpz3mDvKjnA7U41Oh6zcnj6kmspb9n9Kvu6DN
         6xVMpLsUoWNN5ZVvrwdjWYKtahDG/WZwGq97YvQu2LkAeHT7A25e25qgQWkOkNUFoc+z
         JVvbFRk+tZGafWlqPYT81YV69GXEZwcDSzPe9yH7kLtUZMavkKHK7sUfoKJkJ4aaJkSD
         FDGgjtzKRcklDUiAMgqZtoJkWt65HNt/dObh1vsqJNMr2bwq2dBRD6cNdhE5Msz2se8O
         ZIT8bTv+XF4JEkh3A97T2CLx7a/UbMjhaitoKBvimcOXar9e+MCYAgCJ6+Zx2tYkKo1G
         aHCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844075; x=1797448875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zI9g17loengOn3z+P+ZTrgeodajEyHUCLbSJC4jcITo=;
        b=eI86ywi9EQjgfSSy7C6kX5XHXqCLSOws8Br3xxsUtJmYvcOLZV3moEdnSFeGx6fMWH
         Ig7SLCxM/DE/vRmwKrq66bMHan5ggZwg41LNTipzSKARfCa/WzuenUq5f46uau9nH6T0
         e1+JRtIPoMxJG6A8DJ4ZEt3L3NIf2p1Vtrrezc/hj+zirqCFEPBxXvIDyhltuhdrSW9K
         qN4fJuOsAnpWvOPmmeE8c8+wbO6olWSc3UkIifv6iHtI7GmHrsvwo1RoeVt2aZjZBk6P
         E7cci5ar1kD3gwe0Qo5iJjrnljmZf4OO84uz1iwY5Wbfc/Erz2wVvsqFkiPo2rAn2giQ
         rGyA==
X-Forwarded-Encrypted: i=1; AL+hErEvyaGyR8P40LJQDGmWMh2r1jUYpn7wFyRf+SlpV+L54jBX6CqHTUezbgRx873aVONCVr40ksKkSP857Bkh6quw@lists.infradead.org
X-Gm-Message-State: APuU4Z8dgmwxcv0Z7s74Hhwxgax/dMA2LQi/5NKJLvGtuVMwWgKxFNy3
	4sRbM0t/s9QaDTWH69K4u4FFW0iX+eoiVZOKi1Nbtib35zNUrw0i4liW
X-Gm-Gg: AZFdTZfiu/DwA//NKFIOIpoMVDxbFKzgrXA5+no+K4skotV31Kkwvblj4u1xjC1Thsf
	D0MrHWtX13TvKoeoKegZxoZR/CpGWULd6G+7Yrwyej8Umez6B9DhmPM1PMmqa/wTdF3a0nbMn5Y
	jzrjRR8ghwElauc939SP95fgWmF1t/xUp+kFMzWAXNBgdm2x1bbYuoS3IcFdXodxRJlefRv1Su9
	eaR5BmXy29gLSE9rik+Yg3AQjwQBkim7IFlbcf3pyTUgvvtprDn8+egiQFSIJcKwzGrXL8wqKKU
	oJCfxU6rPcOZeTdWnczuCUrqySyuvadOp8e9WH4/m8b32z7GX50EHHvfupe8hg4cnDnQOFj/l+m
	WZCJf7LF0iTUPXBJvPdB4m1pbgup6GAcFreQ5gyqUrjLCYS7DT/gw1PQ6uOKvFMGbyWwVYLZDLK
	3qOMvMHRfq3z5ff3POI1JrM1Ts58fycy0KYUVeFtdYpwzSjXkyUvBq+jV2T56dcfBI3baijP0dT
	k0J1Lcjq9H38VEv+5qMuHZdq/W+XSJnNL2TlDh+dSzXNlkYE4IT1BsBB4m6r4L4xpS7hdiUMbVz
	Ek5vrDFDWkU239x2/VIoCugxEKWFvlzprjSCYz0YFIy+WrP1Xt4PrSwroqDPUEFoiBpRpDYPxZQ
	v5gGy4vrJ6PdZi3rh8EqlMUPT/d42MgA8QKOJEyZO6bWvpF64CQ3xjhpnUhc=
X-Received: by 2002:a05:690e:1488:b0:67d:e75f:123e with SMTP id 956f58d0204a3-6802db2be03mr2064768d50.62.1796844074840;
        Wed, 09 Dec 2026 11:21:14 -0800 (PST)
Received: from zeppelin-x.sky.internal (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6d12sm1714419d50.4.2026.12.09.11.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:21:14 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH RFC] firmware: arm_scmi: quirk: Rate limit PERF_LEVEL_SET fast channel writes on X1E80100
Date: Wed,  9 Dec 2026 14:21:11 -0500
Message-ID: <20261209192111.17791-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112116_620046_DA28622D 
X-CRM114-Status: GOOD (  24.36  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On X1E80100 the firmware drops a PERF_LEVEL_SET written to the fast
channel shortly after the previous one for the same domain. The domain
then stays at the level of the earlier request, and since the governor's
request has not changed nothing is written again until it does. A cluster
asked for its highest OPP can stay at the lowest one (710400 kHz) for the
whole of a steady load.

The firmware reports no rate limit for the performance domains or their
fast channels, so scmi-cpufreq sets no transition delay and schedutil
runs with a rate limit of 45us.

Measured on a Microsoft Surface Laptop 7 15" with a pinned probe and a
trace of scmi_fc_call: of the samples whose last two level requests were
less than 500us apart, about one in five ran at the lowest OPP although
the last request was for the highest; at 500 to 1000us it was 2%, and
above that 2 in 974. With schedutil's rate limit raised by hand, 35 of
1502 samples were affected at 45us, 1 of 1542 at 500us and 0 of 1322 at
1000us.

Give the PERF_LEVEL_SET fast channel a rate limit of 1000us when the
firmware reports none, so that scmi-cpufreq passes it on as the
transition delay. A firmware that starts to report a limit keeps its own
value.

The measurements were taken, and the patch and this message written,
with an AI coding assistant (Claude Fable 5.2).

Link: https://lore.kernel.org/r/20261208040333.303678-1-felipe.infante.de.castro@gmail.com
Signed-off-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
---

Notes:
    RFC because the value and the scope are guesses from one machine:
    
     - 1000us is the smallest value I tried that lost no request (500us
       still lost 1 in 1542). Qualcomm may know the real minimum interval.
     - The match is limited to "qcom,x1e80100" because that is the only
       platform I could measure. X1P42100 and others may need it too.
    
    Tested on a Microsoft Surface Laptop 7 15" (X1E80100) with this change on
    a 7.3.6 distribution kernel: the quirk is reported as enabled at boot,
    schedutil's rate_limit_us reads 1000 on all three policies with nothing
    set from userspace, and still does after CPUs 8-11 are taken offline and
    online. A pinned probe in two 60 second passes found 0 of 2029 samples
    running at the lowest OPP while a frequency above 1.5 GHz was reported;
    the same probe found 35 of 1502 on the unpatched kernel.
    
    On next-20261209 it is compile-tested only (arm64 defconfig, W=1, with
    and without CONFIG_ARM_SCMI_QUIRKS); I have not booted linux-next on this
    laptop.

 drivers/firmware/arm/scmi/perf.c   | 19 +++++++++++++++++++
 drivers/firmware/arm/scmi/quirks.c |  3 +++
 drivers/firmware/arm/scmi/quirks.h |  1 +
 3 files changed, 23 insertions(+)

diff --git a/drivers/firmware/arm/scmi/perf.c b/drivers/firmware/arm/scmi/perf.c
index 5d8b87573..150bc0865 100644
--- a/drivers/firmware/arm/scmi/perf.c
+++ b/drivers/firmware/arm/scmi/perf.c
@@ -23,6 +23,7 @@
 
 #include "protocols.h"
 #include "notify.h"
+#include "quirks.h"
 
 /* Updated only after ALL the mandatory features for that version are merged */
 #define SCMI_PROTOCOL_SUPPORTED_VERSION		0x40000
@@ -825,6 +826,21 @@ static int scmi_perf_level_limits_notify(const struct scmi_protocol_handle *ph,
 	return ret;
 }
 
+/*
+ * The firmware drops a PERF_LEVEL_SET written to the fast channel shortly
+ * after the previous one, and reports no rate limit for the channel. Requests
+ * less than 500us apart were lost in about one case in five, none at 1000us.
+ */
+#define QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT_US	1000
+
+#define QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT				\
+	({								\
+		if (fc[PERF_FC_LEVEL].set_addr &&			\
+		    !fc[PERF_FC_LEVEL].rate_limit)			\
+			fc[PERF_FC_LEVEL].rate_limit =			\
+				QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT_US;	\
+	})
+
 static void scmi_perf_domain_init_fc(const struct scmi_protocol_handle *ph,
 				     struct perf_dom_info *dom)
 {
@@ -851,6 +867,9 @@ static void scmi_perf_domain_init_fc(const struct scmi_protocol_handle *ph,
 					   &fc[PERF_FC_LEVEL].set_db,
 					   &fc[PERF_FC_LEVEL].rate_limit);
 
+	SCMI_QUIRK(perf_level_set_fc_rate_limit,
+		   QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT);
+
 	if (dom->set_limits)
 		ph->hops->fastchannel_init(ph, PERF_DESCRIBE_FASTCHANNEL,
 					   PERF_LIMITS_SET, 8, dom->id,
diff --git a/drivers/firmware/arm/scmi/quirks.c b/drivers/firmware/arm/scmi/quirks.c
index f07de6b9b..567c09460 100644
--- a/drivers/firmware/arm/scmi/quirks.c
+++ b/drivers/firmware/arm/scmi/quirks.c
@@ -173,6 +173,8 @@ struct scmi_quirk {
 DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
 DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
 DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
+DEFINE_SCMI_QUIRK(perf_level_set_fc_rate_limit, "Qualcomm", NULL, "0x20000-",
+		  "qcom,x1e80100");
 
 /*
  * Quirks Pointers Array
@@ -184,6 +186,7 @@ static struct scmi_quirk *scmi_quirks_table[] = {
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
 	__DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
+	__DECLARE_SCMI_QUIRK_ENTRY(perf_level_set_fc_rate_limit),
 	NULL
 };
 
diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
index 11b57ffb2..ba6e36fe6 100644
--- a/drivers/firmware/arm/scmi/quirks.h
+++ b/drivers/firmware/arm/scmi/quirks.h
@@ -49,5 +49,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
 DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
 DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
 DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
+DECLARE_SCMI_QUIRK(perf_level_set_fc_rate_limit);
 
 #endif /* _SCMI_QUIRKS_H */

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.56.1


