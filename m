Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129F2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZyWEYXyi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJ30XApY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OU5MIfOdWe3VdLtpF1tKM5FVg7Wxb7AL0hNrcJ4gIb4=; b=ZyWEYXyiVUoor3
	GX0+KVpCUKVhXHNo3F9JPLys6YrMTiKv/eIn3bcom4sbt52KdCHtgezOQQ/XCNZMqQLemaMWPPVkw
	NuV07gh99XSxtn8wFxUDopQxvRMg2M24aTzj61P7cGYVy200SWbuwr768jsqK1d/4UF+wb73xN76B
	dkJLyhTKMNQMnJD6lAZQVNxNgPKX/x2ZOlE7mwC6g8O+hK9FKrDvDq55rJgBh54A+KBww8kR6Mrtl
	XtfRYPVWO4VhTP23cARtVcgddUDfjWJsDolEzbRpTZKUD7iHDGTOs8um+lyR9rhDjtmHLUfGVGijF
	QkvfsphJvQhyGSGpnOFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4d-0000000BEaY-2tQ1;
	Tue, 15 Dec 2026 17:12:23 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW3X-0000000BEOK-0J3P
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:12:17 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38431138772so1295515eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354672; x=1797959472; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OU5MIfOdWe3VdLtpF1tKM5FVg7Wxb7AL0hNrcJ4gIb4=;
        b=zJ30XApY+rkWk9byXHd+J7Qlrbunk89i1NY2QFDjeuGIfLlfOak3fa/cZCchO/nKlH
         OUVhp3z/rAHeMUiM3P7Y1oPiR0wDD40nXZEv1+mNpZIEAi0ubpxA9VSl+wyItf2y/+Ai
         +qKxdB6bqt/g4Z8lrLcZQ7ejxohDsWtLlNdBeT2EDej68m+065rS08Z8l0vR5T0P6Ndo
         wmDniVkdibT9s4JC0KAOnjax2r+r2l4RtxSHFtuQVsqARzzllJg/HeVbG05yzT8uCQ0r
         oMzdWHjzq2tpoyYtV/T+AzpH22lGcAJ7xicLrtF7/O3VGL14OZJN2MLkHaC0Z12r/LdD
         fiYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354672; x=1797959472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OU5MIfOdWe3VdLtpF1tKM5FVg7Wxb7AL0hNrcJ4gIb4=;
        b=uP+It35F0DjOyJyENPWPdVE9eBP7fZVrKAm6icUb4ZfqPhB1VJnNc0sJVuWyMIM6Xp
         o71w9fO8Cz8b2zyk/FJgLegv2V9f/89iqBGuM1MguWXLjiD3KcqSti88b07cTt1DCkM7
         i4SZuS680/Ny8cHc9r5mP0hLqvIqxjXoNrOQeQi8ga2YBK1BZF8SQDWrFKQ1ULSnIAGo
         z/qL1/id53//RykBwbFNuPTNS9FwLe+eyxUdQlZ8r0jlxiO1yIaQm0I9b2k+0oKBeEZN
         HIVcVJGbw23rJTJnmK4zZ6x4CXX8W+RuIghwQrUOkxxaKzPrme3Astm91ZdHpO8gEL1u
         5joA==
X-Forwarded-Encrypted: i=1; AL+hErF3WWuEqsJctaAi7a2YRjnbFjR5co7oKg5WHuJmBrDjNNJOBKnMR2Uk0vaPi5k7sDalQdUb1V/f9ZMIx/G/liAb@lists.infradead.org
X-Gm-Message-State: AB4q+uEgKemd7a1MxtZKmLBYWDIM3+Yk9EsO6qBcU3+ygGdYqWqc1ZG9
	BUL6fn3bSFU5h9eW8LgZd5NyCiKrCxxE51NtJCqGzpbz2tTyq22ibtFM
X-Gm-Gg: AZFdTZcz87DRynCy4jVYWHfQQJe2Ul/OwUoUU66A+bS4V3QJK77QV0zFw0QmUE6uQ2F
	ELOllESa0i/M6qHAfCtF+cyXyO85M1JS63Nx5v1qTLpF8ub7mRZBWJafwSQ12oW1PpvBvMrcab2
	OnoW5MKLZsKj9rVgDNP45GFyhvLzk46XDTT7s1RxcLZY47Lr+L75a3yahjAMXxReEOwLO/WKtFR
	xdbZdBR4Sq2Fz6EJuUVUkGeI6dEtsy/PZxYIDghSyUq7n9QinAH92NtQFxIEiafc9WYTe8suidB
	FR5AJvsHyRogpyThenUGBdNvxA+jbWTCxx6yB27URQSu3eyXEBQKzYlNcTb++xOVjFynMN/sLV5
	yqoOcUfTIll88P20DQFOvK/U0TLjADh63PGUvQgpDKzGmN0S0dHbsB40CkHhgWbIMcQXZZlP8hF
	aD02npRRe30Qu9hwO94qxaS1mtyjO3gilvMhyGir1WzsPumBWw1zunD1Vw44D0x8wtt4YSEa73+
	O/0YtwmUv84Xjvca1R5pJZFRc2EiOktO0zGW0Od5cCaPXdBZCk3kILPSiLZwDq7uqt2KhhtSRwN
	NPISWhoYmketWp1dU9yYPR8JLXqpwHB+Dnbsw058aIHMw67LtkWjxN9ZyhZwdPWKWo2MXsSrMFw
	=
X-Received: by 2002:a05:7300:72c3:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38a40782aefmr3860065eec.3.1797354672088;
        Tue, 15 Dec 2026 09:11:12 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:10 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 5/5] media: verisilicon: rockchip: Limit the JPEG encoder to 8176x8176
Date: Tue, 15 Dec 2026 17:10:47 +0000
Message-ID: <20261215171051.2074901-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-5-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-5-07357d84a64b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091203_682896_9FC47CFB 
X-CRM114-Status: UNSURE (   9.26  )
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

On Thu, Nov 26, 2026 at 05:00:57PM +0000, Arun Iyengar wrote:
> Limit both dimensions to 511 macroblocks.

Hi Arun,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, Sergei
Khomenkov's stream-limit v3, then this series): 8192x8192 on either
queue comes back as 8176x8176, and ENUM_FRAMESIZES gives 96x32 -
8176x8176, step 16. No frame that large was encoded.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

