Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2842606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nxmNJCqd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GTQH4LQSNR5L1IPafW1zmjvsgKxAR5iakANS/WFl9L4=; b=nxmNJCqdw7PV9b
	irCQj7swhnCpPbSA8HHYnmxCUlNQ4mYO+7v0G97d2ygCFNYMK9nSXhdn8FTQ1T5WcDvo081oz87k/
	wvZAhed5hKdEGil4TNOxRxncS7JdK10+wHoeGgnnJ7LAE5gU1udW9uxuV5V6PFaBu1J6Y0y/EVdlO
	7rSwzDvKbuBXfdqNNaqzOhsOz8nzL4IwbVie0JrhaHZzaKQNnC2E/2v628XicTRDp2UuDlIBVH+JQ
	2GDxba++M9tXd68J3zJB7LngsWeJEVI9ZKcVMlgykKoZtpoDdwIDISefrR/msowPc+Zo7pZcw6X5S
	0HBjNox+Lu4/9B+0aXtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEM-0000000BkLe-21GW;
	Tue, 15 Dec 2026 22:42:46 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEG-0000000BkH8-1Vry
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:42:41 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so12499285e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:42:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374558; x=1797979358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTQH4LQSNR5L1IPafW1zmjvsgKxAR5iakANS/WFl9L4=;
        b=FbTSC5M0GyiDEiOzb6zPlKJ1ri1bKL51/MOgsJ0uavdvLCUK0WlloqKlBvZdxlQc0p
         sSD15WNZHeFdP2fFf20cpIVCQ68GamqPTo04PJech/NaomXzgpEjwiCgwXg0NdGvGDxV
         T/07Mz/5b78l382N4yetcf+Rc0gbqTJbKt0F/OSYt5YASUGjLfDn5haRB5hn7DHHDUsO
         a3T6WU8Qs0BkPmF8oPwA5QVpok9ceFWOHaL/XHHxLZ5D7z22BZWm5NAN4Ob3k5JpkW2l
         393j5a8D5uDjunzAG4XjsKUiGsrke5KUVGUGozdQBQcPCl77YFomv6Y/YlBYPsOF16ha
         pqlQ==
X-Forwarded-Encrypted: i=1; AL+hErFhIRUNEbk0UQyCrApGn+C1ImOsUaOfjaGPE4yuVgR/zhnkjlNlDRc3Of8oS3QJjTLkAGDbh+L+ooUAXJD3h/ZP@lists.infradead.org
X-Gm-Message-State: AB4q+uGDXrYe+UbkL4dTiN2qpBR6Rsbb/e8K9TdIIkSC1jY/Xoy/Age4
	R/nmYL7PY/5eHmcLQ7Y+rW+9ed7G9s66tu83sjy4trjaxt9bKbM+eT6l
X-Gm-Gg: AZFdTZcoA0KLobH+lg+2KUM0Bd5xMuzAWdt7IISLFeMCirx0+6d8ZwikxQRzIlgoERS
	UzW+kFyud4RfOoBHV5tQAnoVnJUlvq6JjZyZNWHHjvKzr2efcM51pMLDHPXDaGeCriS0pyHgq4u
	V1i9wcNud94LmYgqlDZs7Pd1pikXNxViWt+RI9q2oDddClmBnsWuASNGesuAev9XQESlqk6LS0/
	cvTICsX3/Vbf1H8qdizivSt73NDecGYRkZCCBI6nvOMFGXx5uFD0Nb4QV2EHmtxw1Bwqh2CAW9h
	5gxXd7SYbJB1i3xpXdZgQ5sDj12wL+oPcOR9N603w0aAfjOommxn+AKhjbN0J7Rr00hHBNJ5q1y
	47KlBIWdepu7qJ0W4CeICB4WsxXRD4Sj4InE8/wp0PJ79xHdgw9leQuGTc3BnSePlC/DbLBEUUf
	xHLExzFW6A1tHQC7e4k1t04D5TlhHBjWrIaRMMf5hHly4PLTMgMR18J6gpUgB/BN+74hDu0Vi3U
	fuBdKC/mg+gQ+kLWe1ZCyGdlqQhCTqUn1y/HSgxGtLoFP1aXhq1xVYB3aT553KX2h/96SJ8jHWc
	t3yJgMz8dPEOAFMQpsgc4xq5g5vLeEuvZblzlPMoMTeCt3CD3z1ibXY1/OmhDDP5cMf0puk3BGp
	Qog/fAPrLIBKQHan1E9l6ZK4b
X-Received: by 2002:a05:600c:3f16:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bd936b2565mr7626425e9.13.1797374558534;
        Tue, 15 Dec 2026 14:42:38 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1268252f8f.20.2026.12.15.14.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:42:37 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 1/2] pmdomain: amlogic: fix the parent of the T7 Mali shader core domains
Date: Tue, 15 Dec 2026 22:42:32 +0000
Message-ID: <20261215224233.292859-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224233.292859-1-tanure@linux.com>
References: <20261215224233.292859-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144240_418070_82650A05 
X-CRM114-Status: GOOD (  12.41  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The four Mali shader core domains of the T7 have the NNA top domain
as parent, but the Amlogic vendor kernel puts them under the Mali top
domain. A user of a shader core domain would power up the NNA top
domain instead, and the Mali top domain could turn off under it.

No device tree node uses these domains yet: the Mali node only uses
the Mali top domain.

Fixes: ca75e4b214c6 ("pmdomain: amlogic: Add support for T7 power domains controller")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 53e3fa10328e..06603a72af1e 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -356,10 +356,10 @@ static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	SEC_PD(T7_SDIO_A,	0),
 	SEC_PD(T7_SDIO_B,	0),
 	SEC_PD(T7_EMMC,		0),
-	TOP_PD(T7_MALI_SC0,	0, PWRC_T7_NNA_TOP_ID),
-	TOP_PD(T7_MALI_SC1,	0, PWRC_T7_NNA_TOP_ID),
-	TOP_PD(T7_MALI_SC2,	0, PWRC_T7_NNA_TOP_ID),
-	TOP_PD(T7_MALI_SC3,	0, PWRC_T7_NNA_TOP_ID),
+	TOP_PD(T7_MALI_SC0,	0, PWRC_T7_MALI_TOP_ID),
+	TOP_PD(T7_MALI_SC1,	0, PWRC_T7_MALI_TOP_ID),
+	TOP_PD(T7_MALI_SC2,	0, PWRC_T7_MALI_TOP_ID),
+	TOP_PD(T7_MALI_SC3,	0, PWRC_T7_MALI_TOP_ID),
 	SEC_PD(T7_MALI_TOP,	0),
 	TOP_PD(T7_NNA_CORE0,	0, PWRC_T7_NNA_TOP_ID),
 	TOP_PD(T7_NNA_CORE1,	0, PWRC_T7_NNA_TOP_ID),
-- 
2.56.1


