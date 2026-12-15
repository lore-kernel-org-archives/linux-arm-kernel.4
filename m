Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A73D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VgKm6Q3K;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d5THPcky
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YRHRk7GnGcMt0730NQ2xvWhy7mInfjvjHdxhUl75IEU=; b=VgKm6Q3Kdwq6p4
	uAtExkoGprI0p/kF7zn4p2qMBwWiT2/klughY8iYUlkHOv79wLV5s1CPmdQ/XuRp7lprGGljT+S4K
	Zs1E6zG8C/eoD9N00X3uUaNXub8xTbQxqe4rvZIDoef7MPIlQtNP293ox9cZIke9JiigiWmSFSPMS
	vTJ/HMdcNpwWhd/ZDVUkayA7blz3kjOae0YuyzKmYA/KQtb5nYCQdax1KcJhJUPQXowOjyx5n5gJp
	Tzc/IMlQ1fJqZiZJI7jjz8BoYa6jGftER60JowDpULjxdbcDmddKlQCa69am/Qt49d4X69W+tszL9
	cnCr5pytkhBh2iO4G42A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYJ3-0000000BU0z-2rg5;
	Tue, 15 Dec 2026 19:35:26 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYIm-0000000BTtO-2UtQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:35:10 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f1d18fbb98so8969045ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797363308; x=1797968108; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YRHRk7GnGcMt0730NQ2xvWhy7mInfjvjHdxhUl75IEU=;
        b=d5THPckyMFJdzcUhKYCZvdlnvJveS3GTkkqOh8hEnSDnkMwJgpcLceHF6i/ZqG29oP
         lx1eEAlhH6P2B9gcV18UX8NKuGJhygumfu4TahH3TAyXzDwc6u8SSJwwzxWj3fuOBjf4
         8w2G4e6CkE9MTfhpN5I40Edk6DwfpQYkrYJmlCkq2VKTorOhimJbrKydS7IMQ0jVUu4P
         Qk5hrczas5lYySGyy22adxxElgDirYR+QPlInDkhARG534xFzSEObGpuLUAJHx2TWEp3
         xVFV8WsDrRjgUzfvH3+VKLcE+hw5ozsSUrFKyHxgTeMI7WsTLktiPQbS0JAusHEv9y3K
         Qvnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363308; x=1797968108;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRHRk7GnGcMt0730NQ2xvWhy7mInfjvjHdxhUl75IEU=;
        b=T1SlLryCXzzUD1ez1cR6ZYQFvP/pQA6XX2eeTfVm/cvZfhK3kiINTkxSi4EKZkocng
         RdUYepnO+jUzJPV1vcJOX0aSSuKeW3nJOppQyfHLQMqGc/JoVQBo/nK6LiLOy41ieokh
         9ce44eWukuBo0D9Xlgb1zc3XMHSqmRJ+DSA0rrBkeaupPsvgASaYaof16YQfVASFjgw/
         El64BkK63nSsWAK6Vcyjf6aDmgiCuTREi3E4+FNyaAi+a6+uENohXQ5ioWYsXpn8dRny
         FH5ViJNWyeXi09gyy6ciAch96QgOERGvC17MSDO2y6VcQQtBtgrU0hWmYw57QiVP68Hg
         r9VQ==
X-Forwarded-Encrypted: i=1; AL+hErEu1sfzwHvyDevNGEjMsn17ZKjyIfEr1rOAKb4iv9FEpQKzBLPOYHvuGOUYsmSCt38BS0O3avx33baV8O8YEmp2@lists.infradead.org
X-Gm-Message-State: AB4q+uF2PwEuIk1hw6WTqHLvKNUkf90i+sbnmuMoepZGy13+Rq0P9mhu
	7hDXj7kki3BzvWen3JPXvpP3XkH8WjgK2Z/4Z7SxM8jFG35flpBAdqunpwXbNGK+wjbc9iNaLuM
	kfmlW
X-Gm-Gg: AZFdTZeoxv7FrslYFXA19KITLS7i2GRvuEd3ZcA8sGzJp+Zl6VkdfgAPR+I++j/+2SG
	MsvOmL8wxumQUl+f4Tzqw7++GpLCmw3xLgkSq6dTF2ukAd/SzNAB8G6TH56SlHL6iOi/kCX9RDx
	lP78I2RFB/O9gu3LTd5XAbF07USXLX70o3Th9FaQPcpTTTONZ2qySvoLwLDt80djm8L/G8AaPKf
	70wI2Ztye0/fYIDz6OixyZKJFOPSjrzWBikLAgr6eAL2qL7i1rbsR6/w/C7aQU6MpOeoXekl5GA
	KY/4vqZ4VlJ+Hk3ytE/EGI7fUTRh1mCCQCbXIglA5JNAg8ZbjM6o6uFqOksM28d0kmzAqTEPDKF
	x1F3MxC2yQYjY9k75CYrmkqHMiGGaJGXgmGqzJxwJ47HUqALeAPID74F5iftPNTr2zAjsYMR2Lo
	pVJsPtWmUq50dUbOUwUHSvhWIj/35WGBTLcU/STav42o5l4Yi5KVGe6Y5G6QslNfgPkSDc4gZz5
	ZtupNhnWxKJ+NB/BpcdtjhyU9nDc/BqbNYCgL2UAtVjtHIoBjEO4BY8i7lFsV02KQ2SNxax4UaR
	42qYYWgKl3XykLoa5PtUmxW8lv+eyCo6KpVSVmnjsgrEi/MD7lS+pe/fBkzbkdDo30au
X-Received: by 2002:a17:903:3d10:b0:2ed:379:159f with SMTP id d9443c01a7336-2f52122e684mr135555ad.20.1797363307796;
        Tue, 15 Dec 2026 11:35:07 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509b998d3sm27177435ad.41.2026.12.15.11.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:35:07 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Tue, 15 Dec 2026 11:34:54 -0800
Subject: [PATCH 2/3] firmware: psci: Make psci_power_state_loses_context()
 available
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-topic-lpm-genpd-retention-v1-2-733b7cdacbd2@baylibre.com>
References: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
In-Reply-To: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 linux-pm@vger.kernel.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1236; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=FvRCM22Ooc7xjKX7CcGcz+C1zoPNH1UR8B3Bt+nNZpo=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrIZZpZrt9iJqi3eeuPUrc6zO3c09MKNxmWq/C0
 F4E0jtY4gGJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayGWaQAKCRBZNxia0/vG
 ZYuUEACPfdEZc/W2QlaIdwm+PTuZ76fdW7qeQVmOEKvbP0wJxPIrgE+Qt5bUvI5mVkMuanoQua6
 nTlpTd2GQVR6K9svorKNfP4dHE+OsG1/NBVVstbI36+XtODPSmivOYOmg4/YjhPGqWrcun3Yh1+
 dEMqoCUYnZ772PP5KbjPydHakcgJmCxLwResggbUlJjhIkmncLXgeuyfq4ZaAF3VWmoeZaWfwpE
 AtWKQLj5oEx2MyP7bUUWUNrckkl8hFP5cOSrmSEcnoWJ2hbZAXAoLb5kCC04YQxXNa6m/UnWGHn
 yY6DXNVW3757rW2XPSh+94KDu+FchtW4BtSL+6CfUgzit8lIf9wbdMs+U2VVzMCX28GULGwcwzz
 A1HzUGlI/6dJYX90FOFvI8TGbw48Wcqqck8gI6tDm31RJL4x8gcZqwFq4H+XO81sJ4mmW6eIbqB
 JXpesl5QEzr+PCU8RVqV+xtTJxoBZboELkItAcmSMWGNhQsS87vvAumcJ6urIlj03C76tAM7jo4
 JuI6HcRsgJxAa4N/y6D+GA19QZqqK2JjK39+7cGNhtDccp4TShP43bfDneNHxczwf17EixzW53i
 rOF6klSzjR/qKmTDMyuGflyXW5yW663kYGqmKy9Z4lcJzVHKpcMroLfPQ5DPTcDVCj3Vlfg+Ytu
 3ZPPkGk531yCKYg==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_113508_669178_3F34E3B3 
X-CRM114-Status: GOOD (  10.38  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Let cpuidle-psci use it to tell genpd which CPU and domain idle states
keep their power.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 drivers/firmware/psci/psci.c | 2 +-
 include/linux/psci.h         | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/psci/psci.c b/drivers/firmware/psci/psci.c
index e73bae6cb23a..8dd6e328d1c2 100644
--- a/drivers/firmware/psci/psci.c
+++ b/drivers/firmware/psci/psci.c
@@ -91,7 +91,7 @@ bool psci_has_osi_support(void)
 	return psci_cpu_suspend_feature & PSCI_1_0_OS_INITIATED;
 }
 
-static inline bool psci_power_state_loses_context(u32 state)
+bool psci_power_state_loses_context(u32 state)
 {
 	const u32 mask = psci_has_ext_power_state() ?
 					PSCI_1_0_EXT_POWER_STATE_TYPE_MASK :
diff --git a/include/linux/psci.h b/include/linux/psci.h
index 4ca0060a3fc4..26779e016548 100644
--- a/include/linux/psci.h
+++ b/include/linux/psci.h
@@ -18,6 +18,7 @@ bool psci_tos_resident_on(int cpu);
 
 int psci_cpu_suspend_enter(u32 state);
 bool psci_power_state_is_valid(u32 state);
+bool psci_power_state_loses_context(u32 state);
 int psci_set_osi_mode(bool enable);
 bool psci_has_osi_support(void);
 

-- 
2.47.3


