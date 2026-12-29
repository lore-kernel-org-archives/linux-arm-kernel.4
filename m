Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23DA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 09:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YYf/CjPe;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=5VjSuUz6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZKF/5D3C6HskpwVY2qD9BTzVmsY78A/uT06sfKaUFjQ=; b=YYf/CjPe78chAb
	tnQEjVc7W3OgmoVEyH57CNDz9UCMKVPOu7JN0OnoIUQX11fFERAPCZMeRIPmCEUPHbAVF3uYLo2mD
	4cgMyPRnRrzuWWppX6gK59Kykl9z11xZ8hAKiJBSTAczh2gvojoFD3zH4w0jR6ByHd8jWQX/3SRt5
	jDX47l3ZyYFw12FBYJqhYhhK5z7jArfkVy8szBjCUsw8S1aiqhRyyPh0CVej2SoeLw9qDGMcX8xl0
	pIYPMxDAmLU5VHva+RDS09tbOQ8V3j4JRHkKBC9WPz0APtlVyrPfx5Gtk5fUlHDkGOxKdr77XT3Wi
	mfW86snrirHqe0b4Z3EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTh9-00000003kdt-49Ee;
	Tue, 29 Dec 2026 09:40:39 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTh4-00000003kd4-3e2B
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 09:40:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=ZKF/5D3C6HskpwVY2qD9BTzVmsY78A/uT06sfKaUFjQ=; t=1798537234; x=1799746834; 
	b=5VjSuUz66cFvbd1wogpmudrN5B2BqErg+YHwDrP5yXLXg9UQKBXhBgcnvhtlLT+k1pn6drBFqfx
	hwWdb2vvO9f4YcuBdwTA7eSmiVrx0jmutrSW04szH/VWgVPYhWnIrLYdKQqBzeLKx4yiqcPsJywSr
	7lH6PGmuEc7fUgVdcJQqV6qAGVUc1C7Pmsv42sB5XonIuRZAu6I7EvgBuZpcew8cP9b/TbBMd69iL
	mR/F5YJPehRtziGCcVlB/yUalP6uKKfca5Gc2+7VOLgs+SrGZWCgIH0bd91TWws1doYuV5Dr7uwqN
	uQW6zu3AC7FbliYeS7jx/OMMhb/Jbi3Ai9JQ==;
Date: Tue, 29 Dec 2026 10:40:13 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang
 <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann
 <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, Roger Quadros
 <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, hns@goldelico.com,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 01/11] dt-bindings: display: panel: Add panel for
 Epson Moverio BT-200
Message-ID: <20261229104013.1f715b7b@kemnade.info>
In-Reply-To: <20261229-hairy-blue-seagull-af8556@quoll>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
	<20261229-hairy-blue-seagull-af8556@quoll>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_014034_926611_FCF50BA4 
X-CRM114-Status: GOOD (  16.05  )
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 09:23:38 +0100
Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On Mon, Dec 28, 2026 at 12:09:54PM +0100, Andreas Kemnade wrote:
> > The Epson Moverio BT200 has two DPI panels with SPI control
> > input in its glasses. The chip is unknown and not feasible to
> > non-destructively find out more, so just add a more generic
> > compatible.
> > 
> > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> > ---
> >  .../bindings/display/panel/epson,panel-bt200.yaml  | 52 ++++++++++++++++++++++
> >  1 file changed, 52 insertions(+)
> >   
> 
> Feedback from Sashiko looks reasonable and I do not see it being
> responded to. Dropping from DT Patchwork.
> 
What do you expect? A new patch series within hours? A mail "I will change it"
within hours? I will send mails if I think something is questionable. and
include changes done in the cover letter?
No feedback from Sashiko for the first RFC series.

Regards,
Andreas

