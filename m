Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA21606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0+t1aHWo;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SlhrYWqt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4+Gnq9VKiQdK1yM5QXERn+FcyWu+tcLsPAi/Blo01sM=; b=0+t1aHWo6kkoPu
	givO6bZqiBPi0NdsbHA08OnDY/eZzSwkhkjH/lT1c3n9T2eyuRxkwxEJXwXNxr/vfbPVWwKM22Htb
	QB+89BcPrwxJwwfy9KchCwuRHkeMJlcaBDPYZzDfJE1A3k1KpGLYf1UPNJJqEUtjhaOw8hSajOhVn
	lZRtCmSg8Pc7N1yWMBHJOkMC93eAqEZZk4xmesQ1somaTAeBk9eui0sbJ4YBnS6kcIUa3GyfI//ce
	EER4yO02RIFwZ0HL3S2fnRRojiNG9rND166r8W0L95e7/pPKRyLMHvz2XejQkO2UgzzJmD+YtAnV4
	u55pfkhJ6AZyD5sZlyTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpQh-0000000DvOB-3miE;
	Wed, 16 Dec 2026 13:52:27 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpQe-0000000DvMn-2wzR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:52:26 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5A32D4E419DF;
	Wed, 16 Dec 2026 13:52:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 23DD760887;
	Wed, 16 Dec 2026 13:52:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A95DE103C1D44;
	Wed, 16 Dec 2026 14:52:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429135; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4+Gnq9VKiQdK1yM5QXERn+FcyWu+tcLsPAi/Blo01sM=;
	b=SlhrYWqtiQ6Ar8mJ5YRWHWzQThzCk0kHYPmcn6qO3XUbXSoV/h3Hhd13DjW6wH9kEHYLb1
	BS8Fg0PD2EattZMjcFW42nidEL7QTugZlFzbOi17Xx79HJa2/KyNRqdQSgr5hkPhrSt8C6
	DT5YAN8Iss2R9ce9z0Bv2khONu0mkeaZjw/CuqyB8qnfkl6umeDgi6JFIAZsUttbQWrT+A
	x3Cavx3AvQUYzMWQuFlKn2G8bugVoruwuxZgXP4ZTzeyMVp30+rc4Eo/0osGjNDL9C7T/9
	xpiiIA4iLqlCkG9t0QhIxU/uYzgzr5l7va2kCiMTqavxKWkahfYWRwmTOw35RA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Brian Masney <bmasney@redhat.com>,  Stephen Boyd <sboyd@kernel.org>,
  Abel Vesa <abelvesa@kernel.org>,  Peng Fan <peng.fan@nxp.com>,  Frank Li
 <Frank.Li@nxp.com>,  Sascha Hauer <s.hauer@pengutronix.de>,  Pengutronix
 Kernel Team <kernel@pengutronix.de>,  Fabio Estevam <festevam@gmail.com>,
  Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  Ian Ray <ian.ray@gehealthcare.com>,
  =?utf-8?Q?Herv=C3=A9?= Codina <herve.codina@bootlin.com>,  Luca Ceresoli
 <luca.ceresoli@bootlin.com>,  linux-clk@vger.kernel.org,
  linux-kernel@vger.kernel.org,  imx@lists.linux.dev,
  linux-arm-kernel@lists.infradead.org,  devicetree@vger.kernel.org
Subject: Re: [PATCH 0/5] clk: Use v2 rate calculation on i.MX8MP
In-Reply-To: <87cxsvh6po.fsf@bootlin.com> (Miquel Raynal's message of "Tue, 27
	Oct 2026 09:45:55 +0100")
References: <20261021-ge-clk-lcm-v1-0-246cc35b5ffb@bootlin.com>
	<atjIIHkoNwBVDO5b@redhat.com>
	<1jtsmch5id.fsf@starbuckisacylon.baylibre.com>
	<87h5icnzs9.fsf@bootlin.com>
	<1j8q3kkd8t.fsf@starbuckisacylon.baylibre.com>
	<87cxsvh6po.fsf@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 14:52:09 +0100
Message-ID: <87sdzxbaeu.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055225_058890_0827996E 
X-CRM114-Status: GOOD (  44.06  )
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Brian, J=C3=A9r=C3=B4me,

On 27/10/2026 at 09:45:55 +01, Miquel Raynal <miquel.raynal@bootlin.com> wr=
ote:

> Hi Jerome,
>
>>>> For rate negotiation, my suggestion would be to reuse what the
>>>> framework already has: clock ranges, and re-running .determine_rate()
>>>> on the children being dragged along, with the common ancestor's rate
>>>> pinned. When that rate does not suit a sibling's range, other ancestor
>>>> rates can be tried within the constraints, rather than giving up.
>>>>
>>>> clk_set_rate() is a best effort function. It tries to get as close to
>>>> the request as possible, honoring the ranges of every clock along the
>>>> path, and it is up to the consumer to decide whether the result is
>>>> good enough. That decision is lost if the framework recomputes the
>>>> rates of a sibling branch on its own. Ranges could help it decide:
>>>> either "I'm fine with the new rate", or -EBUSY.
>>>
>>> I see an upside with this approach: we could keep one single rate
>>> negotiation logic. But it still requires modifications to be done on a
>>> per user basis to be enabled (but that is needed from your perspective).
>>>
>>> While I fully understand all the concerns expressed above, there has
>>> been one minor point that arose while working on your series: it's
>>> very hard to determine the tolerance beyond which the clock rate shall
>>> be refused. Expect bikeshedding on a per driver basis.
>>
>> This is my point exactly. Each consumer is going to need to do its own
>> thing and it is why I would prefer if the decision was not a core or
>> a provider thing.
>>
>> A decision must be made somewhere. I don't really see where else it
>> could be made than with the consumer. It is the only one which has
>> any idea what it is trying acheive.
>
> I agree, the consumer must make that choice. But I just wanted to warn
> against the risk of endless discussions about what this tolerance should
> be in each and every user. Myself, I didn't know what tolerance would be
> fine for my own case. 1% seems ok, it leaves enough room for the CCF to
> find a working set of dividers without risking a breaking choice, but
> maybe some day someone will come with a panel that cannot be supported
> with this limit, and maybe 1.5 or 2% would have been okay for
> them. Since that's a very empirical limit, expect some back and forth on
> those. "Back and forth" also means "more load on clk maintainers".
>
>> If the range is about HW capability (from the clock side I mean),
>> a range can be set from the provider. Some already do that and I
>> think it is fine for that purpose. In the experiment I've provided,
>> I did not enable the propagation logic in that case, on purpose.
>> It could constrain the clock tree for clock that are actually
>> unused. It still participate in the decision logic if a consumer
>> enable it however.
>>
>>>
>>>> What I'm suggesting is to treat any clock with a range as one that
>>>> needs updating. Its consumer cared enough to tell us what it can and
>>>> cannot cope with. That removes the need for a specific flag, and puts
>>>> the rate policy in the consumer, which is where I'd prefer use case
>>>> choices to live, rather than in the provider or the core. It would
>>>> also fix clocks being dragged out of their range during an update.
>>>> Presumably, a clock without a range does not care enough to give us a
>>>> decider, so the framework has no basis to act on its behalf and keeps
>>>> today's behavior. I think this behavior will keep on being good enough
>>>> for the vast majority clocks out there and it is a lot lighter
>>>> on the math side (which is already quite severe as it is)
>>>
>>> Well, yeah, I see we share conclusions :-)
>>>
>>>> I've been checking whether the idea is remotely feasible. It involves
>>>> multiple planning stages and multiple tops. It is still very rough,
>>>> but there is the beginning of something:
>>>>
>>>> https://github.com/jbrun3t/linux/commits/clk/clk-rate-range-update/
>>>>
>>>> Miquel, if you fancy trying it, please let me know whether it works
>>>> for you. All you should need is to set a range on the clocks you care
>>>> about.
>>>
>>> I managed to pull most of the clock patches in your branch and apply
>>> them to my 7.2 branch (with a couple of tweaks). I then made the changes
>>> to request a tolerance as you hinted (available below) in the two
>>> relevant drivers: it worked as expected!
>>>
>>> While doing so, I realized the whole operation (set rate, set rate
>>> range, get rate and verify) needs to be repeated almost identically in
>>> every user of the "tolerance composition" logic, which probably
>>> indicates that a core helper would be relevant instead. I had in mind
>>> something like ~clk_set_rate_and_tolerance() which would do the
>>> equivalent of my fsl_ldb_link_rate_set() and lcdif_pixel_rate_set()
>>> helpers.
>>
>> Indeed, I suppose an helper could be introduced for that if we don't
>> already have one. It does not even depend on the experiment presented
>> here. As long as there is a user for it, it would be fine IMO.
>>
>> Maybe something that takes a rate and a ratio, like the duty cycle API
>> ?
>
> Definitely.
>
>>>> Sorry for this rather long explanation.
>>>>
>>>> Brian, your series is what got this discussion going, I know a lot of
>>>> efforts have gone into it already. I'd be glad to work on this togethe=
r.
>>>
>>> In case that is relevant, here is below the code snippet which I used to
>>> get my panels working after removing the assigned rates from the DTS on
>>> i.MX8MP.
>
> I'll let you two discuss about the direction you prefer taking. From my
> point of view there are good and bad sides on both, but they also both
> work in my case.
>
> Let me know once settled and I will post an adapted patch series on top
> of it to adopt the selected solution in the LDB and LCDIF cases (+ the
> core helper discussed above, if relevant).

Any news on this front?

I don't want to intervene too much in this final decision, both
solutions work and have downsides, yet it would be very nice to have
these changes merged.

Brian's approach requires enabling on a per-clock basis (manual work)
the users of the new approach, unless we allow ourselves to go for a
brutal transition (I'm fine with this :) ).
Link: https://lore.kernel.org/all/atjBBPgt72Pug6IY@redhat.com/

J=C3=A9r=C3=B4me's approach applies a bit more "by default" but there is st=
ill
some kind of opt-in logic because drivers shall input a tolerance, which
may lead to some bikeshedding on what is the correct tolerance in each
case.

At least this is my current understanding, don't hesitate to correct me
if I'm wrong, but I'd definitely like to see this moving so we can then
tackle the other "big" problem, the prepare lock.

Cheers,
Miqu=C3=A8l

