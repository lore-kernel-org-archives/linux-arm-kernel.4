Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F09606A338
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yXsCjeD6;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pAXJk3l5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DQTxJmFI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=A1ozxTts;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BXpDBi0/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Subject:Cc:To:From:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dzzdsgspS0VR/Gfvgm0FL0r76r1OLeKrh7z/qbSPr6Y=; b=yXsCjeD6E4MOUGCdUS4+jkUfrg
	uNvjpDz29EAyLXjSt1VLGeViDRuclyKD3pFehf5S9r2zV0y5SOsz9TuZoRHtt08Rtb4PD5hnYQSCf
	YKxp383y9ulZ57oGnHcQIzBGs3ggvux11smWsBgfN3S9tE1QusOHIT4wQjcmzyEEH6RhhyiyE0oss
	JRFIRIfUgyYY/ir5F3WIjushu757bQYsm+i0Kf/uZ26i4VQ6O0eV6jAK+RHkuX6VPZCYPIy1cQYpH
	J+obNTibcdBv7RwSZhkuOAVAXlB5tAvWgSiLH49omuyfYepJnrxjl3rlmu5xkpmfiOXDabwO+KBvA
	O8MTVxrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc44q-00000001OwB-2lSz;
	Fri, 11 Dec 2026 17:06:36 +0000
Received: from smtp-out2.suse.de ([195.135.223.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc44o-00000001Oup-2JoP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:06:36 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 20BB71F836;
	Fri, 11 Dec 2026 17:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797008790; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dzzdsgspS0VR/Gfvgm0FL0r76r1OLeKrh7z/qbSPr6Y=;
	b=pAXJk3l5sv6LOvBzTgfzeszty8IYjKTmbG67xemBfIJUP2g5x1XMLrFf9WTG2fj+eCnLRD
	dXIiEsAPWjNMMLhDjMK0/YhoHLzgCZeRkEE48rOkzzT1JnBXUQcM3gnzwTK5z7hKLeau4O
	D54aSyZqH87s7rzCFs/SJKDTo83iArU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797008790;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dzzdsgspS0VR/Gfvgm0FL0r76r1OLeKrh7z/qbSPr6Y=;
	b=DQTxJmFIua+lEx2oduOJSIcXD8boxyPaKpStQhBWRV58Trqb2AoTUlx3OwJn/MaNevnjIY
	dbogdaL6eDZbPDBQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797008789; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dzzdsgspS0VR/Gfvgm0FL0r76r1OLeKrh7z/qbSPr6Y=;
	b=A1ozxTtsACa4DAaipxNffNkMgQ0QHgEAh0FRI1LEcfH0isUhpkvYb/06TLOTipNam8dGbx
	219AeviPig35/5ax8idrFBLX1CyZ144eCUu84+CRDHHLX/UMIiaSN1wIAQifutH2Em0JpH
	HUVvLSmIVjfRb95xP+u3r6BmFAZKvpo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797008789;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dzzdsgspS0VR/Gfvgm0FL0r76r1OLeKrh7z/qbSPr6Y=;
	b=BXpDBi0/QOnCz+eXj78+JG5wwdwOwjRRWRngzy2Ne2XXI/RnOxqbh6m/yu+ZUVYdThrJhF
	VQ6IRH9cWMGGOaAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A5A3413316;
	Fri, 11 Dec 2026 17:06:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id GzE3H5QtHGuCXwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 17:06:28 +0000
Date: Fri, 11 Dec 2026 18:06:28 +0100
Message-ID: <87bj6rycff.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: atmel: ac97c: request IRQ after chip state initialization
In-Reply-To: <20261211085442.462684-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211085442.462684-1-yuanfuxie@stu.pku.edu.cn>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,pku.edu.cn:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_090634_741789_5BD2F6B9 
X-CRM114-Status: GOOD (  14.31  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 09:54:41 +0100,
Yuanfu Xie wrote:
> 
> atmel_ac97c_probe() calls devm_request_irq() before chip->pdev,
> chip->card and chip->regs are assigned. devm_request_irq() enables the
> interrupt line immediately, and atmel_ac97c_interrupt() starts with
> ac97c_readl(chip, SR), so an interrupt delivered in that window
> dereferences a NULL chip->regs and oopses in hardirq context.
> 
> The peripheral clock is enabled before the request, interrupts are not
> masked before it, and the controller reset is only issued after it, so a
> pending interrupt left by the firmware or by a previous user of the
> controller reaches the handler right away.
> 
> Initialize the fields used by the interrupt handler and reset the
> controller before publishing the handler.
> 
> Fixes: df163587eab1 ("ALSA: snd-atmel-ac97c: enable interrupts to catch events for error reporting")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied to for-next branch.  Thanks.


Takashi

