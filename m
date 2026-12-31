Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BF0606A684
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 15:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OWk8onaP;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=NwWKqxId
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k2c1mL9l7nRRrjIgRnQeGBaIG70UyLBqCpnOz27hsJE=; b=OWk8onaPTADl25
	en/68qfiXLdgQTgPyQ4eRq3Tzr/0lvNxgDFLsieAKQDCiZ36ir+AT4ltZQWfMpTMI8GR++lCvh/UZ
	6CYfXSZeU7dXEGn2CEg31hFWGqfsm8qjjFvZ8Qsm6Ej8hJXB6L56dCnnhdvdSFGI8xiUzcgIcaeOX
	H+0Ub4Coc0i1JcmCh++5q+LJPZa6fswABf7VMsbOqX937JpRvW/RBrwhFQAaR4rlvfTaSwWvDIYzk
	UoOLspJTfCpObNv9FEq/dneDq+ddcDyMcnDrD09b0f7ZAH7B9fDgRhh6BMdHvNmJIsg8ddAZzHUai
	c1Bye6+MFeaw51CygaLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIHd-00000000G40-23OR;
	Thu, 31 Dec 2026 15:41:41 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIHa-00000000G3Y-3CZ0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 15:41:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=k2c1mL9l7nRRrjIgRnQeGBaIG70UyLBqCpnOz27hsJE=; t=1798731698; x=1799941298; 
	b=NwWKqxIdkjcjPlLpJEa3YAnV1LUNGhB1q/jm3WfHcQd3N1DsE/YXn7LhzWfve6s6EoDjNwYdh16
	FlzbT8+QwWuK4GD84g6M9g5WlWeRKmau/FOw6M7WHvbRWneDr5FV3dm9kEfqiI7gjKgze02jT4/NT
	OjsSgNxWOy9I4NXUn9qZxYaPjXVkjJJWnAyjEB608bbTqil0NDnq7Dm5nqzzGjbllc9EEcSwzmcJR
	EmMeq18a+AF+Fc655b7lomf6HwQFUsC7fGv3oYEOOn784GONNyapW36CQy4S9rHvCR0MWImzfIUQX
	viZcqolGyCywKRUmV2jRYqAQD01Vg3R5xT8w==;
Date: Thu, 31 Dec 2026 16:41:06 +0100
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
Message-ID: <20261231164106.3834a9ca@kemnade.info>
In-Reply-To: <39d05f3b-1954-4a32-beda-38bf04841e67@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
	<20261229-hairy-blue-seagull-af8556@quoll>
	<20261229104013.1f715b7b@kemnade.info>
	<39d05f3b-1954-4a32-beda-38bf04841e67@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_074138_832558_5DD02732 
X-CRM114-Status: GOOD (  21.65  )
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 14:01:00 +0100
Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On 29/12/2026 10:40, Andreas Kemnade wrote:
> > On Tue, 29 Dec 2026 09:23:38 +0100
> > Krzysztof Kozlowski <krzk@kernel.org> wrote:
> >   
> >> On Mon, Dec 28, 2026 at 12:09:54PM +0100, Andreas Kemnade wrote:  
> >>> The Epson Moverio BT200 has two DPI panels with SPI control
> >>> input in its glasses. The chip is unknown and not feasible to
> >>> non-destructively find out more, so just add a more generic
> >>> compatible.
> >>>
> >>> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> >>> ---
> >>>  .../bindings/display/panel/epson,panel-bt200.yaml  | 52 ++++++++++++++++++++++
> >>>  1 file changed, 52 insertions(+)
> >>>     
> >>
> >> Feedback from Sashiko looks reasonable and I do not see it being
> >> responded to. Dropping from DT Patchwork.
> >>  
> > What do you expect? A new patch series within hours? A mail "I will change it"
> > within hours? I will send mails if I think something is questionable. and
> > include changes done in the cover letter?  
> 
> Sorry, it was just a template answer, of which indeed the "do not see
> ... " is not applicable. Goal was just to let you know the status in DT
> patchwork.
> 
Looking at MAINTAINERS, I see you are not only DT Maintainer, but also
for reset-gpio: So regarding shared gpio usage here, my plan was to defer
that problem (drop patch 9( and after
https://lore.kernel.org/lkml/eb0dd38d-b3b4-4131-bf40-7045c8b447c2@gmail.com/
is in, make reset-gpio use gpiolb of quirks (not needed for my usecase but
for backwards compatible with broken DT, see
4d6d0a4639a335df10598e6a4373299bc3f167c0) and convert the bridge driver to
use a reset controller rather than direct GPIO to avoid any side effects
of enabling HAVE_SHARED_GPIOS. Do you agree with that idea?

Regards,
Andreas

