Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F06D606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 03:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JhKxJNQl;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=iJo/laj0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R5Nir8SQESSZyv58B7AIPSJJbmD0nIWNHx4gZ2uqDnE=; b=JhKxJNQlEula9p
	QqLvsxOneA2JI2dJFR0QlZbRD2p8RYiAp3qEBgGcdXT6X0b5uBUkEJZEgCEzp4Msn+bwz3bYlIjcO
	OdVGvne2Ttux661U56DYXSyW1sd64AIyyOVg00xnc/onReW7agkuXkrBWRI11oj10FTeTXpXIGPEb
	HnlHpok3IXgqgj/AVZCZ2uNLguYsZBb052+PBWgnTk3ID7Iw5Y9fdFi2czyP/Etq7etg6hg2uJpNw
	OxJc4dLC7RmwX608xFEqvskajvu/KrPNgun07EGeeJ/BT21FbI8SwG2tYZuEYU9b47ce16r2E6O7t
	9cqqlaHhL5k6ZbWsWpCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZgrs-00000001yVp-09XI;
	Sat, 05 Dec 2026 03:55:24 +0000
Received: from mail-pj1-x1061.google.com ([2607:f8b0:4864:20::1061])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZgrh-00000001yVH-38Ve
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 03:55:18 +0000
Received: by mail-pj1-x1061.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1127674a91.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 19:55:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442913; x=1797047713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R5Nir8SQESSZyv58B7AIPSJJbmD0nIWNHx4gZ2uqDnE=;
        b=C8mGh0GBEWAdMvHBPLe9XREoSfu0QHg8e5wR6A0HSFZWkDBptvYMJE9wlMlePgyq9C
         95yZ35jaQnWXAwKHGSBzebD6jhr3ynKyPl1CiC0rcYjrfJPL5B8EuwXzYj+9uDDcPbj9
         D3VzcDwwkmf/bozk5UEPRw6nEuZA9hT/CPxU0ES4VelBZY6IcF+9USMp6Zadi/My3wCc
         /od0MHSjJ0zXinAhH0RZoBGeJ7y32KTtxY3HQgbv3aQok3m1r37PxeOCdH9u89yShkRK
         BWmHiTgPHJSqF0a7SCaFAmsx6dAE3KZG65SFaCjwNKs0ezgCdZWZ6F6eSTIN4V74JpzV
         NqRA==
X-Forwarded-Encrypted: i=1; AL+hErE6nRGyNGsPeFVxv5180HWJE9uQBiuBmgTW0sB2BpMNotJBsO5QaKlSmPZuot12BQwNsNH8QglzeaIVISfUlG1Z@lists.infradead.org
X-Gm-Message-State: AB4q+uEmHZDqd36UgI+i+gVtnC4tcfi8v8oELLwXwCU49Kyo/ESASIze
	RZoK/x2+IaCsbsT8leeSWUl2Ulmv8KcKTBcMfO73WpVh7lIrWxvhvHePZ9Bg7ywuiQp3X/PfrY/
	O4wN47CAWo7TkYNRnwNiX5hOiwaIfw9bh/yDV9osdu2tMI1YNO1m+PRyJO8RIcshY4RujWkKpDs
	DtkvgKjkdjepNF+fxA8EqqHwi8R0QrJ4an50bREQ45OigA8P9mIwn0fLciTLMu1jC41V8XumwC+
	0CAZJo1VTBaOqNaUaqNEiMnGh94AY5IUmE=
X-Gm-Gg: AZFdTZe44j0AQ2/NzVkrhRoKY68Z4SFR59Fo4+Nq5C7Jxqk6mqQN7PUOZuI95t8uCnC
	N7SmISNIS/6Pf4+2XZPtiI9esk1r3ky64u2biU5E8CW/ARFBG9J6O7M4p+mVI3Vso+FUf+CV39c
	+3GVONVcM6fYBe41IIwR+QfdipwOm70JEGarcOjATHA8q5CBpk3FPh+93mLiAgV23DyaAiy6ecJ
	kTzanPKXKAr1ZQPCWA/RjvpZVE0YfzoXTUuZB7DO3g1+oFwhaMs6j2S3MdtF4w3EE/0xdByyIkT
	v4d1ppaQgfagY8Sr2+RUDLY4/000HgHnr6wYT/kakVAVB8oQruBSmU5VO3dpwHYX4cRs+dK1dM9
	o7lb884S7Je0TvUrJCGpGvxI47IkEpsGp+whQgVUtzcYsELhK+RuOhgFWz/TF1JLRr6HHiAMyA0
	++o5CeERDYjqUmN/0fcMCuho6UmYxC6+lcmgcDQgaw
X-Received: by 2002:a17:90b:5607:b0:3a8:9d0d:ca50 with SMTP id 98e67ed59e1d1-3b5e063ec3bmr3692529a91.10.1796442912794;
        Fri, 04 Dec 2026 19:55:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddb90a8bsm2832817a91.2.2026.12.04.19.55.12
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:55:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dee8f485so23040066d6.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 19:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796442911; x=1797047711; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5Nir8SQESSZyv58B7AIPSJJbmD0nIWNHx4gZ2uqDnE=;
        b=iJo/laj0Pb4YI4ZgPUQuwu5+iUBSo3jZp5F6I7B0TPwFjDK2L6SP/6agD03jCYJMlm
         W2S5f/0Y50uT/MKZO+00Zx1wZKtS9NVBLiVHJ4Dm+3nvutwL9IeaKJYvQjUHPs866Gjm
         7irNlHXe8tLI7ogRwybCxLw9zlzdTcLQGiPsM=
X-Forwarded-Encrypted: i=1; AL+hErH92rWx+N4Dt9v3ku/xjLoChAHhK7gXuK26y7Ot1G/1wjElVQFotm7ZoDqPTFPdgCI8P4R7+9vFo9qEObE9UPHQ@lists.infradead.org
X-Received: by 2002:a05:6214:c85:b0:91e:9699:5f05 with SMTP id 6a1803df08f44-921e2465020mr68044466d6.31.1796442911417;
        Fri, 04 Dec 2026 19:55:11 -0800 (PST)
X-Received: by 2002:a05:6214:c85:b0:91e:9699:5f05 with SMTP id 6a1803df08f44-921e2465020mr68044296d6.31.1796442910966;
        Fri, 04 Dec 2026 19:55:10 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a495bsm37954256d6.34.2026.12.04.19.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:55:10 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX6000 v1 based on BCM4908
Date: Fri,  4 Dec 2026 19:55:08 -0800
Message-ID: <20261205035508.415306-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202100006.157858-2-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com> <20261202100006.157858-2-kudzo51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_195513_808348_EB78F4D2 
X-CRM114-Status: UNSURE (   8.92  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.2 (--)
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Wed,  2 Dec 2026 11:00:05 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> Add the TP-Link Archer AX6000 v1, a router based on the BCM4908.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian

