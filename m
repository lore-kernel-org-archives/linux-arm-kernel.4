Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1289606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 16:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z/JkMHF0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vyem5oBG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=; b=z/JkMHF0A69wV2
	2p7NiXxdaMre77gj0RNzxaTHx8qWm+ObkGfJzlO0iFaJDdQJeH7DJd2lxsO7e3Rsmi+CxnxgklKBt
	OBDNsn+Slla68VzjEnglY64DyiHacfiOZ5VSV/Xi4Z1u2i3SKcIi7XCp0IHWCQuA+nvDq1ztqZ4QO
	hmNFEM8QCZpe1ELV7bNwuARsWFNlkEXcDjEsOAB63fFCA/YNaJyQjxvfjHV/Lj+bbs5VlCGTHvvTr
	ORgL1XzifcIMbSfYQJnTCUq8cVLlXwKsj2WeiJrLZQBb7lLqH276CyETr+Iy8gS+Qw6H6KV0y4Hv5
	iTV1tUJ5Ns/d4OD5C9JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewxI-000000056Tk-45Go;
	Sat, 19 Dec 2026 16:06:45 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewws-000000056JL-2d2h
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 16:06:21 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso4421031eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 08:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696377; x=1798301177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=Vyem5oBGoYlbN1s7UVW/nebpRe2W8JMheRI3Kk25Dlcm8nnigAmRiaNXh3LUxbi/LE
         sjBhKEcG4Ao+KecW7Zjd9S64CHOTJLxAC6er6gza0ejR7BysuLTZ3a7kXgsi7+7oYVIl
         fg+otvzvXtJ9z2/bY0PM3vineRMVT6tbKwiXjYysgjvKiTJpjvkcHx2LwFhbBuavJuE9
         YDr8uUjKqIIRT7ETV2HZoTjraJfNimzuVT8XFdPkjOZDy5i60TUyCvT33d+kAljNUMHq
         QIzAu+IfOYlgQBkDwBj+3P1Xq29Z7aeXA0md6PEfPl8x1CcSuRUJleB3eaZxM/1EJHs3
         +dqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696377; x=1798301177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=lC9lHTuQAV77MG37C+yHDCU2XxvpnTsF/EJhySxYUt6AC19xt2dqwDzlyV5mx4umpX
         uvf9klHIXIxePD5ydY22AOEcKWaXfgcHn/xCVqcIXGO8iIen8p5KAC74aR/JeQNZwHvN
         jPJ+gkRrmG5hEja3FCB/GZVAPojzsq7T5sGY+Qx0C+FON5X3ZPSxYmu+iLdwL+Rekop8
         FT2LEauFGDFW2CNJZz9IfjCIKlJYywRgHk6cfynvxiypjjCIaBi749N6YWLgoWwrepCv
         +dLPAYVp7ZfRJce0qgsE44cS5UP0e/cxLhW2kl8AWyhRrTBev402ippfRQ0uiQh1zYH6
         RWWg==
X-Forwarded-Encrypted: i=1; AL+hErGXrlRI+SsxeYG+quZ49XMyr1SYgtTNWd0E6ljKf6Bf7RPaVHJvynBrcVub92xYxGLKtk7ff//5yct4jqQtVQ14@lists.infradead.org
X-Gm-Message-State: AB4q+uG5IGEep9BF7Bu8Xej6BnjWU4+5/FFJrQD1Tw3ACeksOSn65JdS
	qKaqdRMC/k2jwT/wTV8VSkAb/0Kl+9AQ/uSOxS7AgHU4/B/XzMR58aYr
X-Gm-Gg: AZFdTZd0Iy+Qskphp6D9nZBgx/MCaai5JolTRU1joK8IpZDr7ggK0gGvRWOMaK4trrE
	xHoya+Jnd1sgPElVMucZekUMRgnrW4n7UpD2aF9VLkyD5nXsmEfYeSTQQjgq8iyhuU6iA80IaYG
	dHZqdx11Y8ZUfuow3YxdYHx7Y9fSbJFOhHhBhh84yTqRYdF1hNNbfc762hjTwsyKmoi/QHgZUeF
	Y7EJCWoCU3uv8Z+s3mlw5CcUz6VbIzmW2NRzlYpUWnkoh/2E/W7VvO+uXJMwz2WzP4JhT7KEBq4
	cM++qycTwM7riF3RU2CftBDmEOuxWQP+fS72XhWCQuYLgzvlPuK44gbI1BIFSaPkBdICRh63ueY
	ZGEd5lhW30dxCZNNzVULOAvbBEB9BBo/EpwvgEx18Vb6JxSMflh5QLYb/ef6yNliF1QjYfaZ13k
	hzKEyvdELoLaBd7b34SUPj331jcZPFPPyPyvm85/Zn1+3h3C/hJaio1WZq9BRhXSdj5woDnyrpv
	4cbSW/XV0Q1Gy8sQAOxhtVaDzVTmacFL1lZ689CcoC+QasGIAue0DzKhhu0BTWNLRza7UfH3q53
	1r/xk0E/oKw8LW9vUnDRYRA/z+5V7f6bDRCcaGm6yHgY6B1lBv1vekw9IwRqyuIQ/fl71ogpZYr
	T35F8xaIHmpRMBD9/7MJQ
X-Received: by 2002:a05:693c:890d:20b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38a9d091e05mr1747139eec.28.1797696377073;
        Sat, 19 Dec 2026 08:06:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:16 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] mfd: rk8xx-spi: add system sleep PM ops
Date: Sat, 19 Dec 2026 16:05:47 +0000
Message-ID: <20261219160550.2496966-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_080618_744557_308980C5 
X-CRM114-Status: UNSURE (   7.68  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Add the same PM ops as rk8xx-i2c.

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

