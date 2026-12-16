Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6611A606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eQ3nXRpV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7QtgpkH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=; b=eQ3nXRpVvy4k3+
	sdWLyJHSLSOYiX8+ZQ3BeQ5T0NxBfMXD7u9jHcH64DNtcKOQHjJHw92BEb7URf9zbo5dMEJGTdEX5
	GhcLDQ6Z1QSCB52lIRH4IjEU0LF8i5n8f1iWhLDkPfnql3pbeN0Jf++va9tDw4BuvhB8CGGDhiQhU
	AW7Ja36vd/C0njjxWyFLw5Qd4IeekRSssI2H9xdz2OXpW4UH8jViWZTQiai3txWWz7iRuGb7Aivt2
	idJEoaxe+Tf2nGlNsqqwtanRuJ+/UweS0Etp41aiQzDDA45Y6XkkB4hoVDFslINBUgXCINLhpgUyX
	pWNjtbNo23aORlgQYXfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmiE-0000000DU5L-1Z6s;
	Wed, 16 Dec 2026 10:58:22 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmiB-0000000DU4C-28Pf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:58:20 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bd84544573so13489305e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 02:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418698; x=1798023498; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=O7QtgpkHa+nX5WXQn+Iz305usNmJKXRnBfQUn2JS04sXjpvN031RwAjjid4UqZHY8J
         AhdjXOgFFLKK4JWWU5L+irQbeF0hmVjk4bWzz0t4Gfdio6KMGAPeHlNdnDBnsEZ0nebk
         Z9FZXdK0wL9DrmFpY0i1WRcoEii07iOUle/N8PYEsF2Bm9Qis20CB9fPhyxnFaG7TI1e
         dqA4E3z3NctKdE6K4FvcQgLOTjuqX2Fc7ksIIhjRZSwQbd2bdFg7P0G/CwuO57D8aPPn
         ZQlMXtS5WsK2sypR5+ckg8IsdBrMfdiQeEkMsPkcnezJg4RhB+DubdwzKx71b1N/w+Gf
         LtIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418698; x=1798023498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=YLEhPTum8UHzy1320DAHCSgoAosYd6A/8kTwIhJkrhS5HKov3hM5YXd0PwMZm9+kM5
         YByjuOfzDGMAEki9szmYbhgV7lC5cpc+qDZ9eONEHWc8num9EN/yR33IaxZVCDpwLgBh
         0UG4bitKFjHtq1NE9PNUjlRfXJ9u9dgKwTVX9N+2r5+mryWsOBDeXI5vspdXK8y7AsAN
         1bQyvuCMIZJ26Tw5qQLOEu72dsjpsRAm2G+YnpOXsAqBO2uXn4f0Kcf9Jt0OhLLdZuID
         6UiXN4YnNp3MtEF08zEKcjBWBO2MjXV287lnCaDKzERe/q++B1xlA7m0C7tGNzYqmwFs
         Ay6A==
X-Forwarded-Encrypted: i=1; AL+hErFvDaGM+CWgmg0sCeVFmZoWFVAqafXccr1cNTAtovmMoFS/lDmdDjIWcpH+TU3Omi9b2c7tLV+REJMYNXBBSgnh@lists.infradead.org
X-Gm-Message-State: AB4q+uGQWIxokIO7Lv16WmHWvFoKKyQv38HqDc6QeReydATNuMPk8tta
	Qq/D6GtVvI82DYHsAV42M21W7RPOZR7gMZxRo8e0JaOrWp4Mw40vm8d4
X-Gm-Gg: AZFdTZfurJB/o6bBXnTEXWC7UGoBNWyk+X9BUJKDXLyEG75DLObdpdiYLcVCjOv20DD
	QHhX667u1V9LeE2vN8avj3aBADl9LJzbrJPZOsbh1ob2TgAGJeujDEjaieWYjX9Yex+yeV6Ie8j
	nY3nnGUF8tamiyUomp/bHRABH4hb3XRUksilzqIO1XReih6uAwsjWt+98g99ycBqUoGwz+8kMwP
	H+tjP+WhIGgi8uDgEZHlIBqwoLlYq0O3EhAig0ru9ZVV6iLBS6JPlPof0ht6Fc2ogVmjSyjTahA
	0JN9+UGFGAcf7P9q2Vq8ZuEiA5MFK/jzh4VpNHTXCTW05H4D4klnDiwq7L9l8ztUkon4F3H3i3/
	VyA06q6o9Qk60eziEteZiNnssL5RIwQ/6TuFcx45JkzNPMJc7ZZNi/6DUN8ukn7HfE2tvStnFGH
	hslJNd4auHdZTcoP1dM8CSRbUKCf5wSZ9emNDbpl3perB5exGY6kUrEElVGixpOUhOLNbzgHqG9
	6c87n151jWAo6NC2rERwfClv55ZVTM65PGd1YuarOdW3LMIsv/U/NGNBWgmiivHVxajXzcCKVze
	k03yjxeWihDKIOvq1wCcO+fGZZfilNoPPso5RJPitdoAUebnP0TDFVPgngdK7Taz
X-Received: by 2002:a05:600c:8b72:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd92e6297emr38638805e9.35.1797418697456;
        Wed, 16 Dec 2026 02:58:17 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm4799425f8f.51.2026.12.16.02.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:58:17 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 18:58:10 +0800
Message-ID: <20261216105810.154876-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <20261210074442.386124-1-shanshanzhang711@gmail.com> <20261211051729.542007-1-shanshanzhang711@gmail.com> <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_025819_559116_65378C86 
X-CRM114-Status: GOOD (  10.09  )
X-Spam-Score: 2.8 (++)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Thanks for the review. I posted v4 as a new thread with your four
points addressed:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

On the Kconfig question ("So if we have pin control we select sys
control? Why?"): the select is gone. As you suspected, the provider
already defaults to y for ARM64 ARCH_AIROHA; PINCTRL_AIROHA now also
defaults to y there per your "otherwise make it", so the select was
redundant.

On the registration: subsys_platform_driver() as you suggested. A
plain builtin_platform_driver() registration would happen at
device_initcall level, the same level as the pinctrl child driver, and
the built-in initcall order follows the drivers/Makefile link order
where pinctrl/ comes before soc/, so the pinctrl driver would probe
first and publish the sleeping regmap. subsys_platform_driver()
registers at subsys_initcall level, which is strictly earlier.

That ordering also answers "Have you tested?": no hardware was
available, so there is no runtime test. The children are created by
of_platform_default_populate_init() at arch_initcall_sync time and
have no fw_devlink dependency on the parent node;
device_node_to_regmap() silently creates a generic regmap instead of
returning -EPROBE_DEFER, so the provider must publish the raw regmap
before any child driver registers. PROBE_FORCE_SYNCHRONOUS only guards
against driver_async_probe=; the probe maps MMIO and registers the
regmap, so it never defers.

On "This never is removed?": of_syscon_register_regmap() has no
unregister counterpart and the publication is permanent. An unbind
after publication would free the regmap through devres while the
syscon list still references it, so the driver is built-in only with
suppress_bind_attrs=true, and the publication is the last step in
probe.

Best regards,
ShanShanZhang

