Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA295606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YFjLiUNh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9R4eI+t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+joDg14uAGwuEWZgFM+cD3Yt8uDNUkhrZiRHic4yS5M=; b=YFjLiUNhRFoCps
	wpXm5rD/F85SkxRqx6vn7bZAXnPfxVx4m4y8gT/KFJbE4WZcDjV4FMvwQN/s28LidE2uzByJ3jRmF
	hqy8geKNPrbT5cRRR8+aeVw+z73xdHJcM9kEp8PQuNoSE0qGeAMXRFR4HhX+V1ZTsRK5CeyF07GYZ
	MNH0nbrwL9eN40iVPpM3sO4J1uA/JXw4fh1F56IW+jqs9ejUibFo+BLcGv9P0YDFVPACgwAle+RsR
	q18+6sHaNby1KRYVLhMYt26FDZdzwg9ur3J/xKgxFHcHuMpf+P2HKqT1SacOxQIBjgMy57m4L/tk4
	z/ljAr5lpg3iAQYQPRpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLxM-0000000DPuq-3gMM;
	Wed, 23 Dec 2026 13:00:36 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLxE-0000000DPtM-2Ys0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:00:35 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8e647b688a3so1251506b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 05:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030828; x=1798635628; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+joDg14uAGwuEWZgFM+cD3Yt8uDNUkhrZiRHic4yS5M=;
        b=o9R4eI+tSVYIHFNI534MIaDce160v/cKte/2qihvaq/qaUnnGG3eFSJyhoWefBtQa8
         hEF6PNgQ6R3mRrLTXyvdryIgZZAZQut2k/76+Vscj5hrJp0rfEzCcqzgidm33jUHgQKE
         lob5Eie9FMVVxSz/ne6Dh3sDUsPmqcsrlnsRm+kugmyifSuszECy3UiA+5O2H3ghsN41
         yexfs6urE5aSFsnLKEGJYX0a76wxzeue7MqypDkMAJhsJds3FLwG1pvnuItkmF05KqKs
         2N0hl+pBmHd8D+W2RpOlYR+nUlOFBgw8SgKEMEMM6xAoZZHlX5DNDwxmgMqvYToxJwRz
         /1zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030828; x=1798635628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+joDg14uAGwuEWZgFM+cD3Yt8uDNUkhrZiRHic4yS5M=;
        b=K3yuKoRCPAcc+s5ExYsSNYUwR0XBYt/d4F8YkP/36iXPU/WVfqoa28LptSkqu7p0dP
         dqw41IQZsrcWyCAXo+EaSgiNqltWw//yQ+Re922+RsDGVBsSzNMjvJudRWlJKqOwrUmE
         bm2x79/aWje5DkGc2rqwU2fcCNwrS9T1tujnz3y5fLxolhZYr24+35HHvqtStD5b3PXS
         UJ2M3cGSxvwsEaQjpt2TKmxgr3gzaAqfvjv0k1pUEki6EfMrBs2JmMXDrau0u5oyf4qI
         uqjtGkNzndQvW+XnW1bGeBb/lJBs4LAEqh2NvlBIivxi8tzDozM5VMqJkJXC/a6NYyDK
         oVyg==
X-Gm-Message-State: AB4q+uFA8WyEIRyh1Bym4NKePdVuRLcnpP6IUASRSZ1iXXxyJpyjiEwk
	E9v356s7fGy+W5SSXUeuagbM3g8rm8UVQFEOBblfrVTXS9YDNYPARZd2
X-Gm-Gg: AZFdTZcZ+A2HgrFqnbnDv53k/5INiYxiIKBvYGaooYOVCABlL601Lt36B9OMZcHHLs9
	m6GZP2M1b/UrKufyvVLy6jjr4ewMSKZIB87aq5hIgfpmBvJsRotpy4xkW3q21NfSUPIcHrEAWDM
	tY1SBk9dPN6Bsdrq4HEuQTmz8AJFcnzkH54AuzaSEJayG71a8fq6oE66szP9L4hb69/phbKFTrg
	4v4y8W5crgluU2yLbbxmGEc0NX8WycGF7MHGgpft8Sryx86AYmB6FzBLdfc016yb81lBsr7Mlz0
	C4p0RLxN/Ttka7Ng8/7eBhqirePpxRBOLzcHH+TL7Tg1+LIYR6EmZb8k6YN3XiiVvGkFQ4UeyNv
	tBtKYhhjyjTTIzEvgIocb1n1c0P26pFlvCH9l4R6aVXB3QjwFs8g2FyRSZoXRFVDrinSnKrXDpI
	T8j5zhNXy8lLVOAMrqHlZFaluPv7TgWhEvNDa1VmS2ZnC1eXDCDDBqRzkKiReH/p12XF39MUtYa
	yLGpBkLKim5MIW37EvhmEfTQpg7NU2XDh6tUs2XszguPkhX3SisrqC9JnuXXkbklc7XT9fzfx56
	JBsFS8Jky3X3lzEoW1gNUHf+Kg5wNvH1rmaUhfllwC+MpyKMOI5KIXM=
X-Received: by 2002:a05:6a00:2d86:b0:8e1:e0f2:4f5c with SMTP id d2e1a72fcca58-8f274dfcd9fmr3397593b3a.20.1798030827658;
        Wed, 23 Dec 2026 05:00:27 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm10888295b3a.31.2026.12.23.05.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:00:27 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/1] arm64: errata: Add Cortex-A720AE 4679312 workaround
Date: Wed, 23 Dec 2026 21:00:21 +0800
Message-Id: <cover.1798027350.git.leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223021822.934843-1-leeonion.muyu@gmail.com>
References: <20261223021822.934843-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_050028_646280_32E01F24 
X-CRM114-Status: UNSURE (   9.48  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

v1 is available at:
https://lore.kernel.org/linux-arm-kernel/20261223021822.934843-1-leeonion.muyu@gmail.com/

Changes in v2:
- Use a weak-local CPU capability so late affected CPUs can boot.
- Update the shared SPE RES0 mask as affected supported CPUs start.
- Add the ARM_SPE_PMU dependency.

For v2, I also tested the SPE filtering path on an affected
Cortex-A720AE r0p1 CPU:
- All six positive and inverted reserved-bit filters were rejected with
  -EOPNOTSUPP.
- No-filter and event_filter=0x2 captures contained SPE AUX data and
  decoded into instruction samples.
- Active same-CPU observations confirmed the expected filter registers
  and local CPU erratum capability.

Thanks,
Ping

Ping Li (1):
  arm64: errata: Add Cortex-A720AE 4679312 workaround

 Documentation/arch/arm64/silicon-errata.rst |  2 ++
 arch/arm64/Kconfig                          | 16 +++++++++
 arch/arm64/kernel/cpu_errata.c              |  9 +++++
 arch/arm64/tools/cpucaps                    |  1 +
 drivers/perf/arm_spe_pmu.c                  | 37 +++++++++++++++++----
 5 files changed, 58 insertions(+), 7 deletions(-)

-- 
2.34.1


