Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56620606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 19:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VigL0Ymq;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=hJEUdT8e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:Subject:References:Cc:To:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZtH69MglqMgy3ubCAikUGMU4qRmFpd5UMR1UDe9+6lI=; b=VigL0YmqncNpUT
	O2v97jgJW91YYSzGPldBzJ0Z3GJFi04+d2nWcfXNJQ7VIObpoeGiZ93+NiXw5ocvpfLij5+IlOaP6
	DhwUg+6z08RjjPEmMKhkiBOHcEzYChat9DIcS5Sk4K2Q3VbfaHyZOM97cf9Eb+4iT8bWyyMUW8HbF
	8/x76E50RBxsNf6UBSdVa0UGcafDlrqsyO3bY6ilu+40EnjszlsLtUuimF22XrsxoOmE71At0HTzx
	11Lyn/2aergzWcOEBIhwq3+J+MdXWYgk7Ki+6QbTZ3XiyYz85wpS0KKozMmOO9hM3utWZs0OirHtq
	yRgUlvP66GmhG6Drw2SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXFE-0000000073T-1H1c;
	Sat, 26 Dec 2026 19:15:56 +0000
Received: from mout.web.de ([212.227.15.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXFB-0000000072G-0z9S
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 19:15:55 +0000
DKIM2-Signature: i=1; m=1; t=1798312548;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:QIkgJ+Xp5msfDsUqqqGdPjHK99Ld
   VrpupRIwSc5rZxzzbXBGZzn1wVzFxnEW7wTbGvvWcczJHn4YHRcSzDOhR/tmGyRyW4HbOn0i/QV
   NmLmunfQxJZO3NEG0fCSk45psZJNU3SdB0BAsnRZwi/v4sGgvLFUhXfIAa+vVPW2qXa6scFDRn3
   1gCjF9KSQeQud1T7ONpSjfPWl1VLA6GlxQCKl0FFFkd2B3oYnPKHET9wsLKvfCTbebYGYjaqts/
   G9uUq6RrXkaP/7r0DQDbRvijkT0ixdLx+vfZhrLo0T4GKRQ8Rjk41AxxxA/i9qZGSdsQmbXX4IX
   JZ7J0DZIFKyDjg==;
Message-Instance: m=1;
 h=sha256:
   O/GKmcYBvYpyBb9Wn9KD9vvnf7L4sXOTM9igZbXCQo0=:
   ZtH69MglqMgy3ubCAikUGMU4qRmFpd5UMR1UDe9+6lI=,
  sha512:
   jAE/+Ki0WneDjuqZXoFWPt/l+4aKygIjGXnNkRZOGW+Kj5MdWLBnC4TlZGqYQeBZSOR69z5hneyFdg4+sk+P9g==:
   772VjMMfMbRFB9+3kWE69Z0RToa53CfPAYfgQPmQTbUhR9vp9r4f9I3fcezGZIlXFOVOyEFW7L4MbwMbpAurPw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798312526; x=1798917326; i=markus.elfring@web.de;
	bh=ZtH69MglqMgy3ubCAikUGMU4qRmFpd5UMR1UDe9+6lI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=hJEUdT8ebo1DPsDskamgKW0R+uBq0uT+So+ijYrv+4ECQFUWf1T2cCsWRXanEPO0
	 Ux6Hlh1hO8w9qzSunRFp3TLvhZNG640TEv42CX/JKqKZeLAz1wSxuZWH5irijuLX/
	 tMylk5dVEiVbcHSPEvj89qQuYOHk7tjkesQb/iL1xAcVM36GQnPQgSHa5zuLSMOyh
	 lVN38vGB+btz7Eo7L29uUomARVuua7yk53oH5ftabnnvW6nkmBVBMxEn5r05sYDs+
	 tVxkKF0Fv2zeZY1YLZf33AngLLLgRaaec+ptXhgc2R0RkLlEL4FbieSeHZ5F13+JI
	 tLZp/n9mFVjdS1syrQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1M4KNZ-1xhoLv13Oj-008Kqv; Sat, 26
 Dec 2026 20:15:26 +0100
Message-ID: <64ff2182-1c35-4f17-9fbf-232b0820d0df@web.de>
Date: Sat, 26 Dec 2026 20:15:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Aryan Sinha <sinha.aryan03@gmail.com>, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Cc: LKML <linux-kernel@vger.kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Andrei Simion <andrei.simion@microchip.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, Jaroslav Kysela <perex@perex.cz>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Nicolas Ferre <nicolas.ferre@microchip.com>, Takashi Iwai <tiwai@suse.com>
References: <20261226170314.3166-1-sinha.aryan03@gmail.com>
Subject: Re: [PATCH] ASoC: mchp-i2s-mcc: Don't let signals skip the wait in
 hw_free
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261226170314.3166-1-sinha.aryan03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:oQS33QuaYwwYAw+PIS5yvx18BS/oLqOAbWZz4o7iGtRU4fSDLJr
 ldkvJRvSq4g959ykYmIHGa4KcWZ+WQbclM34c6qHZxEbmlMDZ++oC0aIz2dA7SXeX1vMo4q
 b7IR3pGeLdNqF/T7YyB6cQL38XhA+SxeBFY+BdKBAr+MxzwxRHrIVHPdzETC2DuRNmd6bAt
 mj5BLtpSZIoPA/c2W/KVg==
UI-OutboundReport: notjunk:1;M01:P0:GIpojEF64Bk=;U9EQ92o8faoGhW3NbcKUwlLQhTC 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 WIuJy2B5R543h2rtp2eSMrmS
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_111553_701987_F4E0A9B6 
X-CRM114-Status: UNSURE (   4.77  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> the hw_free waits for the last samples to be transferred before it turns=
 off
> the clock, but the wait is interruptible & the result is only checked wh=
en timeout, With a signal pending, the wait returns once and clock can be =
cut in middle of a transfer.
=E2=80=A6

I find such a description approach improvable.
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4#n660

Regards,
Markus

