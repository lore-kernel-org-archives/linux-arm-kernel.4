Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD147606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=doIT+a9T;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=m03y9hHJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mPqYt+fkdqp2t1is38vA4yBE+GxDT3YKopbHJzu4yK0=; b=doIT+a9TT8i4jeZReupnxUeeJn
	TUvYM2oX+sNsLKMAqmPGbU4+H7Z8dWUkDt/HIR4YtM4YA/HwWo0M/3XgKKl4pFB9uWW2n8tSMYOPm
	iJ/jJdpLVKKncmAtHYj3oAC7Qqlph4YRa+mjoHzNG5FGCQYVQ3ZPv1GTs4BMkBGCPjxBKJEdi38L7
	f1A+Huo9+wFcKJdOodoIGy8oIwn+m5lUjUvv5VOAHFgSMTxq/ec8WuWQ6I6nZKln+oiIoXk97uVD6
	A9MzgPkCfNkF5hAHioA36iuEtjdslsjuuy9L337gKmhZTTfNKb7E+mCEjOtSr6x9XTmsF16fLrXDx
	AaJyJjEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYIp-0000000BTuc-22yA;
	Tue, 15 Dec 2026 19:35:11 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYIl-0000000BTst-2ObZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:35:09 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so711400b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797363306; x=1797968106; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mPqYt+fkdqp2t1is38vA4yBE+GxDT3YKopbHJzu4yK0=;
        b=m03y9hHJM9Vpgj7dftDvuc/FC6cSb0Wni/YR48tx6VXUgekWfOI4x270OjEhAPpRwm
         ZgDZg6G0XhYeNL5OVfGnr5hCf8sR2887wOQCrsaCWMytIuK6mSdAD10dQJILIEPhZzhq
         RxC2sW3CYAQgL4QCj6Uw+s2BT77O64A+KrMKleX48tD7KiWPf6JHVaj7ghuBeOUi7tdo
         d6QCz6z1cK+iG92EfBJcZrQBxOK6/Jpy6XppG55DhA/7PRAXkVjbSV7sSfBfDmsJ8jpn
         nr3gUCnRGGOdfeuVdriPGKi/1XUU+DrkM94q8vHl+IV6x2qGBuNEqtkhBiR4SdZOxcul
         0oig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363306; x=1797968106;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mPqYt+fkdqp2t1is38vA4yBE+GxDT3YKopbHJzu4yK0=;
        b=0NrhSQrmzfCmFfM7ey64lHfMhjZ4aTCshQL/RyqU02Euwevkyby+ri84AmCkhixEKR
         VnvUdSryM7NE91anS+rzJcSGeL892lVN0AP2dbrMuk9zgL3Rnabjp4qDAMt0FjE7yu9b
         38nz3Esg8CvPPG/HrgrGvrJaDavUuJ4eO4Pt/vBehX6895YhOkOfZwgKjQP0ma2zJ5pz
         yjlmFQC7xBvQob0qUA7rN5C+3pY+OA8zXKhbugewBbNWz+byOdPrkvwWDNf84S4ylfr2
         PuB9VSaoHnq7l5pYfjzcNyLoVXHMwfXGQjgU/dDJeXq7hF/KqNHypHs7k36PEhABVLQH
         Am8Q==
X-Forwarded-Encrypted: i=1; AL+hErGljwow1IcqGZtxvVROCo9Wx4qjs98VWnQDaxpMhpNrS0JtXQRE0WH7Zv89/bp39IIYxCC+eyohGE8kzSWTu9pW@lists.infradead.org
X-Gm-Message-State: AB4q+uFeuRHodyp5nYSJwUtH+oxbap78qrNbSYRGzpKtN2jBBuzYULdC
	7rHtBTBbU4iJAj6vAoeXhBbxQ+x9g7G6z3K2L9g//5UkCUKwiYA29Lko24Im372+Jvc=
X-Gm-Gg: AZFdTZdjCzvUKlNI6FmiAXgvQzrXAaZinOFbHlH7fh6qdVXF8u2aW7hhx+62RwTUtku
	DAtLbsEPx6tRi859ZK7PjuPdwc3ck29guihksfPm6lGhuMfjJ0Ff7EWyALlZavn2D4bBDerRpTv
	A6hUVgfep+HxTvJpDSNlqxkWOiEskq2K2opuEYvtYBbDdx6+OSi1WpU/M1XbbnM7S7dOZA+vM9S
	jJftYO11pObZX2ka/deSfXpsuPqzfcuUd4eul1YYSyr2Xyqu7QrETZ/oqxceIiU3JEXNoQ5IZvY
	B+AZaJPizTMR6/GO5Ee+u9tvle4rMOdpSW7XO4JcKc06slqtiY+x4Jlt5R+ovDHNtC0RRZvrM9q
	u8xhCpqluSPCQyfL6LH5I7dO958kfZC0YUmyH4h1SCinXZhP6oB0GtcshKClzCrtAO8vjzyDjZT
	3rxb+ReKlRFFLs50moeFXIQxoH7qmUIW/6kw9IvbKXlClbD6NDQhDvOkfdsYi+opJeOvWVQ7oB9
	laEb5eHjlVc2l5QDIRMz82wST8l1iHmU1p0jCZQq6MvoOKpXZAqhIot9r2qrS/GRShlGhg7vj1D
	sFuky01fBfD9IVBD0CQvLOImkcil7eaT5/zZniHG4VYmtOI=
X-Received: by 2002:a17:90b:4fd0:b0:3b8:6e3f:5911 with SMTP id 98e67ed59e1d1-3b9460640c1mr431052a91.10.1797363305997;
        Tue, 15 Dec 2026 11:35:05 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509cfc4c0sm26771245ad.72.2026.12.15.11.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:35:05 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Subject: [PATCH 0/3] pmdomain: Support devices suspended in retention
Date: Tue, 15 Dec 2026 11:34:52 -0800
Message-Id: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFyWIWsC/y2NQQ6CMBBFr9LM2jGUFEm4imFRhhHHSFvbQkwId
 7eKy5e8//4GiaNwgk5tEHmVJN4V0CcFdLduYpSxMNRVfdG1Nph9EMJnmHFiF0aMnNnlssLG2Kq
 loRnJEJR9iHyT96997Q9Oy/Bgyt/g34j8WsppPjQYbGIkP8+SO7W2Z4ORNPT7/gH+fQ3wqQAAA
 A==
X-Change-ID: 20261214-topic-lpm-genpd-retention-54a07cb5dc4c
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 linux-pm@vger.kernel.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2320; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=PmmIsB1Yyly+MsmvOYw1PM8Top72ap0wlZFizH9dcMs=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrIZZoIsN2+moVxarlvRs5vUrVd0fRTLAM9veEc
 LLWFr8OjAuJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayGWaAAKCRBZNxia0/vG
 ZRPjD/45xnS/n8EJN3myFYco7c9P71i6uxGmVwn0fWX0FCxgnU+lgK42IREZgEDz6ymylJgWEtX
 3FkgmBJPSDuuEaU4U356VDhsgRhY7xZTZ/dUOSy8DTv/ahfxRXk5RhIDzKksdCLlB+32tph1j5i
 yVVTCKNDzjrgajNWzu0B0r39+nb+84umA67fjLNbzdY3DKkm66uUcb8jLYpocRm5QqTcBZpy2R3
 ouHxAxL/dnP/v3i6n/dZlXQI9xVIL/0sko2ZWcdzxa3Aux57Bnu9ZRYw3uxxnmoZpab8+Na74kh
 rUlEUsQDdk3lCVnqUtwJOtmWCec5PHvA2x87w1LM4HjmQ8a0bIkeun84cgIjVeEJMDbmdHJXx62
 YRZeVU1cfw7i2N3ZOzVFeAuL+DLl5SIZAej3QIpKrn1uSGc+mrFG8f6z1OYrkZcqZgmcuSusTLd
 BWQlQBPoUKsjIEwyqPRoxih4KWUxdtug0eEL69jDxCENmOC6uLlL9/ZXMr1AyklXeWBmX7HNu6F
 t4BGtw47tL4CUB2+vBo6LHFWgt5CWENTPakOxxRpIYB6gjfnk1mvzbw6q6IrSQW8d5rg+jXcjvH
 lO2blV2LXzHUcfEQE8zH0868zQiyxC3ldwmYhQfO2OwGB2+yD9gNC2Qn2BJZGRrU0nUTFbDE5CB
 ebD7qCdWWoMgsnw==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_113507_633224_C7956F64 
X-CRM114-Status: GOOD (  11.31  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

genpd treats a device suspended with dev_pm_genpd_suspend() as off, even
when it only entered a retention state. For CPUs in s2idle with PSCI OSI
mode, this lets genpd select a power-off domain state while a CPU below
it is still in retention. The firmware should reject that composite state
(and it does on TI SoCs), and the CPU then retries it until wakeup.

This series lets genpd know which domain states keep the power, and which
devices are suspended in retention, and limits the domains above such a
device to retention states.

This can be hit today when the deepest CPU idle state is a retention
state, and more easily with my PSCI series [1] that lets all CPU idle
states use the domain-aware s2idle callback: for example when the CPU's
power-down state is disabled through sysfs, or excluded by the QoS limit
while a domain state is not. There is no build dependency between the two
series, but this one keeps [1] from hitting that case.

[1] https://lore.kernel.org/r/20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com

---
To: Ulf Hansson <ulfh@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
To: linux-pm@vger.kernel.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>

---
Kevin Hilman (TI) (3):
      pmdomain: core: Add support for devices suspended in retention
      firmware: psci: Make psci_power_state_loses_context() available
      cpuidle: psci: Tell genpd when a CPU suspends in retention

 drivers/cpuidle/cpuidle-psci-domain.c | 14 +++++++++++++-
 drivers/cpuidle/cpuidle-psci.c        | 16 ++++++++++++----
 drivers/firmware/psci/psci.c          |  2 +-
 drivers/pmdomain/core.c               | 64 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++----
 include/linux/pm_domain.h             | 17 +++++++++++++++++
 include/linux/psci.h                  |  1 +
 6 files changed, 104 insertions(+), 10 deletions(-)
---
base-commit: bc71431221f5ba8bb33918399552636e059c2c45
change-id: 20261214-topic-lpm-genpd-retention-54a07cb5dc4c

Best regards,
--  
Kevin Hilman (TI) <khilman@baylibre.com>


