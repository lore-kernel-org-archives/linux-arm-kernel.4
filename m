Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8117606B502
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A0bABLnc;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BKKRgYio
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=; b=A0bABLncj0370/79kM+Y6VZuLJ
	R9yhkjb1VKGZghj65nnlRw8AiENZYHdc/NwbXcPsOtKelVViGKNEKFRoyDbnteRA+63ol1t3xcH7O
	8ET7Y0TjwZPgDlLI2NJkolpTuh+gBDH2c9WI5pjRbCqFJjTpAgHAqkA77sliu1DasuinfKd6aYnYP
	5NLSxZmrgWC4pvEuXYZyAcQV0RR5mhpkxOVBdgtQ4wUivRnX5Hn+epqDN3WsagYYJJKYiUw7oNBbq
	YuO7H5rsvW0sXS6sYEfZ/Kq5kxNEWJW7GlJ4nsWomKdcfsScbPz+L9YrBRBtTfpSL3raef3z+G0KL
	N1A4Ze4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5H9-00000001djJ-0pUn;
	Fri, 11 Dec 2026 18:23:23 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Gd-00000001d6R-159H
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:22:52 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-5727b04b81eso1040857b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013370; x=1797618170; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
        b=BKKRgYioWbre0p2D+wO0IChLsbfjHuIJgCq46N6q0cZwPs6TQnRXCyREhT3zjeTnNb
         tGaUWqa2cETHYLpsTo20tXrlH7M4ms5p2OXNsSOywayNnt5iG2XhPngibnIMGlz9Wuaa
         5ro3dPVTJSRofZFYWNU6VRohUETqy50epQVfJejl7znrzANpCuSOcolgHdjXEMcKnoSO
         uv/JHEhIz8V/FN4pt11+IwcSRDTUvrn1uJaEFY7WDl0Z3vFoRnXtEEyt6VIxbbOSNpe7
         RrGfY93ZWa4v/S0VheKYowyBqT4HSkwNDWMCp/as19AS8AtThS9ztmFEshcO5t4N7HLb
         7yEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013370; x=1797618170;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
        b=xNZyqVXt0PMCBhq34Xt9NcHJSOioAwYBpyAg5v2ZevW4CQueZ/EEmu6eLZ+9I2nWdE
         bBEyxCgfeEP01Ky1fvAQMqSjaLsXDqyW4ukBaMf3AZ2d2K10CSnVl41luq9f3N4VBKUJ
         xGNIHWdSXs+/BOL6SyBg0VYZYwKhAXCbFTt+jty6QJ+4f+nRCl34lhOknkST+u68zOY/
         GJsEbEczN+ATurtkv5Al20kQBWhz7VIU6owps52Cls2ZB6ygfK7WZkLRg0pVuLloZ2I4
         yrSEHLkGySg08uuObgAM1Ff6BH4TvqqUWsx7+1dkeIGCHiO6yYd73Hh9CeFrD9T22dbt
         xuuA==
X-Forwarded-Encrypted: i=1; AL+hErFI3td/qAhruM7YWPGIWKrbTXWJoX9xxN5rAxEMR5xUvNVDuZLo5hmekZfwwKK0l4Gy/EJ1XxG/LEDbtuzWx3E+@lists.infradead.org
X-Gm-Message-State: APuU4Z/6wqhO3m98yCLjdHkMGbFVPatARk3Saim0SJq5a+6rAKfgCrkL
	lUlE17rjJdRj7oBFrbG3bjdCFFwW/7/HTBzf+CLoDCnoQTFtSoyarObuPI79n1MA4mMdvOh8xa2
	bL3b+37uo4vEm+dATUFZMSv0tuw==
X-Received: from ilbej8-n2.prod.google.com ([2002:a05:6e02:4e08:20b0:53e:21cf:3e01])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c16c:b0:564:48f3:dfa8 with SMTP id 5614622812f47-57fc6272cb3mr3994386b6e.11.1797013370003;
 Fri, 11 Dec 2026 10:22:50 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:17 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-11-coltonlewis@google.com>
Subject: [PATCH v11 10/31] perf: arm_pmuv3: Expose number of general-purpose
 counters in sysfs
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_102251_343403_D8F16787 
X-CRM114-Status: GOOD (  10.89  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose the number of general-purpose event counters implemented by each
ARMv8 PMUv3 instance at
/sys/bus/event_source/devices/<pmu>/caps/num_counters.

This allows userspace (such as VMMs configuring
KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS for a Partitioned PMU on
heterogeneous systems) to query the maximum number of general-purpose
counters for a specific PMU without reading PMCR_EL0.N directly from
EL0.

Suggested-by: James Clark <james.clark@linaro.org>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 667ce27d2347c..1676f13cc7c38 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -457,12 +457,26 @@ static ssize_t branches_show(struct device *dev,
 
 static DEVICE_ATTR_RO(branches);
 
+static ssize_t num_counters_show(struct device *dev,
+				 struct device_attribute *attr, char *page)
+{
+	struct pmu *pmu = dev_get_drvdata(dev);
+	struct arm_pmu *cpu_pmu = container_of(pmu, struct arm_pmu, pmu);
+	int nr_cntrs = bitmap_weight(cpu_pmu->cntr_mask,
+				     ARMV8_PMU_MAX_GENERAL_COUNTERS);
+
+	return sysfs_emit(page, "%d\n", nr_cntrs);
+}
+
+static DEVICE_ATTR_RO(num_counters);
+
 static struct attribute *armv8_pmuv3_caps_attrs[] = {
 	&dev_attr_branches.attr,
 	&dev_attr_slots.attr,
 	&dev_attr_bus_slots.attr,
 	&dev_attr_bus_width.attr,
 	&dev_attr_threshold_max.attr,
+	&dev_attr_num_counters.attr,
 	NULL,
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog


