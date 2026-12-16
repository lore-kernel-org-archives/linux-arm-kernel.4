Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED148606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v5fHrjLN;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lt3gyn0E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j8soU0r5mVMVZ50hJ32rzyPpEJd6bzOJiKyO5sh9H+U=; b=v5fHrjLNLvnDJQ
	Y22Oi5oi9eIiVn4RVhx2Id6xmfztiKEJMK0Giopj+uNBfT4bh0R5pvBUrFLHlxmqvztlF15ofooUP
	on33areU6dDkRcupHJ15HYT50Qxq1pR+kzIG36oBip5ONMWRKeUsP8ArM3RetDgj61fAenUCF4cKW
	JSP/uIVLBkwtE3vvsjr9VBzd2EgKUQY3oIWfWiBga9/t9GKLMwqTdBG9yjpWSJ8B8iElpAXTiRm2s
	Ldryiq2m4pKkL5z1Ihgo9KmTRUellL267cTF5p/s17g6Rcesgvrm1ioJOrUf8+LGn7DOijtEW2L8M
	qEQvMj8UIMM6JIxN3fDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtgM-0000000EkG4-23Ls;
	Wed, 16 Dec 2026 18:24:54 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtgJ-0000000EkEN-0MM6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:24:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797445489;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j8soU0r5mVMVZ50hJ32rzyPpEJd6bzOJiKyO5sh9H+U=;
	b=Lt3gyn0ET8UlSCPPUnpgI1jjPvVhX4tFhsxQJ6j3oDNI9YhOAy87RBP3c9SpvyBHgtUlJX
	o3EDWQVrMpsOY87WbgPdkhnMP85B9xaiG4QgFHWxY9MB+CHHf+IbLDIi/TABmWO/URLAmf
	8/IRf25IrNZtqfWoTATEV3zUQelNblE=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-622-VsO5r-12M-OaN-wX0t_BDg-1; Wed, 16 Dec 2026 18:24:47 +0000
X-MC-Unique: VsO5r-12M-OaN-wX0t_BDg-1
X-Mimecast-MFC-AGG-ID: VsO5r-12M-OaN-wX0t_BDg_1797445486
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so130690685a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:24:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445486; x=1798050286;
        h=user-agent:in-reply-to:content-transfer-encoding
         :content-disposition:content-type:mime-version:references:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j8soU0r5mVMVZ50hJ32rzyPpEJd6bzOJiKyO5sh9H+U=;
        b=EpQYPPICpwGDJoQxuQos/Z6Ur1HrnCWJNwoTlaymRiP28MA56dglxqg6v63nLrXL9/
         W5ji4wJ20h1SEancGq4BBWBIlQoUVJ8ZYAOg79jjZwvlaNzm3ppqig0cnYP5aCjw05Jt
         r647voe2Bfglxg3JJMa5xfoW0vmcPSb5HfwG3ZIVCJkbZPhkVSMYGoqJ0UzYQnbbkmeZ
         /MxwerJMH419vcOroWWSrVtRPebUJWFqKgzsF7Z5H85Lxkijf1RmVGbHAbctyOS1Z0rz
         cdgOjMYzHqlDwFNtWKOubZ8MS6UnDb+luAEZ0qmmCxqu00jolCKSzCnwe0BUgNpe4e6Y
         0XFw==
X-Forwarded-Encrypted: i=1; AL+hErHqmCGsWzJpAYYyZVdjvzsE1KvSbbFZz2dt2S63iTQjF26AE+FJB5PuxV8ax6SsL5FIuScNvtSeONrsSTsDa2CJ@lists.infradead.org
X-Gm-Message-State: AB4q+uH6hZu73quVAVf4DCtRvUwhSmforYkf/XrqDS48kQQeD+yeYaQT
	qoj7dyeTCSfNXebbWc+5mh9ecq2Sozn0vsn/5H4sQemFaotjs2Awsiezo96oySQYqspabu8IHPF
	dMTV168Z551JeRM9s5foCqfx57X6kPNNU3g14SGiXCWuesPe1eRNbUHkT2babkSnbG5cHSIxF4V
	xL
X-Gm-Gg: AZFdTZfC5wvJBzoPCMowrkf2zw9Q4iZcb87fz+pi592wwZfwYmnG1+5Op0iC3VuKkpL
	s687VUwoiQaaPhoDETpCQnIwOseMbwWBh3POvsf22adXfbM7DJIRsRGVfp41+skwBOaTXr5ahNl
	xC9BXKj41is9Y3QzDwPFfUf6iu/H+7da5RhK7dk6iD287wtrdEQD0AxvWF0NzWgG9nPBx9hvN7t
	Wz1rniKSt2jPPwG8VNE7NOMlFJICqj3HimQQ4CrIwhkNiHbADGvVCdUE7SMzbtVerFuuUftEdeP
	Fa8YBOQ4qJ4G8vkY43IeXjKCMzjIHEF8SSjVEA5oIJ/RRgm8GKayAEv3d1p8KZwqnMAC1HL1wwl
	GKQpfoY7eXHqIT+I3av6C3na53PGTElbsnD3jioICdUP7Tl6Vbw45oO/vzgQvg+fO9rytp96ISz
	i40GR6dhQb6g==
X-Received: by 2002:a05:620a:1a0c:b0:94c:8549:9a23 with SMTP id af79cd13be357-94d80327593mr573130085a.43.1797445486149;
        Wed, 16 Dec 2026 10:24:46 -0800 (PST)
X-Received: by 2002:a05:620a:1a0c:b0:94c:8549:9a23 with SMTP id af79cd13be357-94d80327593mr573120785a.43.1797445485428;
        Wed, 16 Dec 2026 10:24:45 -0800 (PST)
Received: from redhat.com ([23.25.77.22])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63bbasm234916185a.14.2026.12.16.10.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:24:44 -0800 (PST)
Date: Wed, 16 Dec 2026 13:24:43 -0500
From: Brian Masney <bmasney@redhat.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	=?iso-8859-1?Q?Herv=E9?= Codina <herve.codina@bootlin.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/5] clk: Use v2 rate calculation on i.MX8MP
Message-ID: <ayLXaz2iejHT8wZy@redhat.com>
References: <20261021-ge-clk-lcm-v1-0-246cc35b5ffb@bootlin.com>
 <atjIIHkoNwBVDO5b@redhat.com>
 <1jtsmch5id.fsf@starbuckisacylon.baylibre.com>
 <87h5icnzs9.fsf@bootlin.com>
 <1j8q3kkd8t.fsf@starbuckisacylon.baylibre.com>
 <87cxsvh6po.fsf@bootlin.com>
 <87sdzxbaeu.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <87sdzxbaeu.fsf@bootlin.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8vJmsa6RzI0j4rl5V0BUw9AD8oRFn7XvjWLs02fNROs_1797445486
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_102451_205633_931093FA 
X-CRM114-Status: GOOD (  67.67  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Miquel,

On Wed, Dec 16, 2026 at 02:52:09PM +0100, Miquel Raynal wrote:
> On 27/10/2026 at 09:45:55 +01, Miquel Raynal <miquel.raynal@bootlin.com> wrote:
> >>>> For rate negotiation, my suggestion would be to reuse what the
> >>>> framework already has: clock ranges, and re-running .determine_rate()
> >>>> on the children being dragged along, with the common ancestor's rate
> >>>> pinned. When that rate does not suit a sibling's range, other ancestor
> >>>> rates can be tried within the constraints, rather than giving up.
> >>>>
> >>>> clk_set_rate() is a best effort function. It tries to get as close to
> >>>> the request as possible, honoring the ranges of every clock along the
> >>>> path, and it is up to the consumer to decide whether the result is
> >>>> good enough. That decision is lost if the framework recomputes the
> >>>> rates of a sibling branch on its own. Ranges could help it decide:
> >>>> either "I'm fine with the new rate", or -EBUSY.
> >>>
> >>> I see an upside with this approach: we could keep one single rate
> >>> negotiation logic. But it still requires modifications to be done on a
> >>> per user basis to be enabled (but that is needed from your perspective).
> >>>
> >>> While I fully understand all the concerns expressed above, there has
> >>> been one minor point that arose while working on your series: it's
> >>> very hard to determine the tolerance beyond which the clock rate shall
> >>> be refused. Expect bikeshedding on a per driver basis.
> >>
> >> This is my point exactly. Each consumer is going to need to do its own
> >> thing and it is why I would prefer if the decision was not a core or
> >> a provider thing.
> >>
> >> A decision must be made somewhere. I don't really see where else it
> >> could be made than with the consumer. It is the only one which has
> >> any idea what it is trying acheive.
> >
> > I agree, the consumer must make that choice. But I just wanted to warn
> > against the risk of endless discussions about what this tolerance should
> > be in each and every user. Myself, I didn't know what tolerance would be
> > fine for my own case. 1% seems ok, it leaves enough room for the CCF to
> > find a working set of dividers without risking a breaking choice, but
> > maybe some day someone will come with a panel that cannot be supported
> > with this limit, and maybe 1.5 or 2% would have been okay for
> > them. Since that's a very empirical limit, expect some back and forth on
> > those. "Back and forth" also means "more load on clk maintainers".
> >
> >> If the range is about HW capability (from the clock side I mean),
> >> a range can be set from the provider. Some already do that and I
> >> think it is fine for that purpose. In the experiment I've provided,
> >> I did not enable the propagation logic in that case, on purpose.
> >> It could constrain the clock tree for clock that are actually
> >> unused. It still participate in the decision logic if a consumer
> >> enable it however.
> >>
> >>>
> >>>> What I'm suggesting is to treat any clock with a range as one that
> >>>> needs updating. Its consumer cared enough to tell us what it can and
> >>>> cannot cope with. That removes the need for a specific flag, and puts
> >>>> the rate policy in the consumer, which is where I'd prefer use case
> >>>> choices to live, rather than in the provider or the core. It would
> >>>> also fix clocks being dragged out of their range during an update.
> >>>> Presumably, a clock without a range does not care enough to give us a
> >>>> decider, so the framework has no basis to act on its behalf and keeps
> >>>> today's behavior. I think this behavior will keep on being good enough
> >>>> for the vast majority clocks out there and it is a lot lighter
> >>>> on the math side (which is already quite severe as it is)
> >>>
> >>> Well, yeah, I see we share conclusions :-)
> >>>
> >>>> I've been checking whether the idea is remotely feasible. It involves
> >>>> multiple planning stages and multiple tops. It is still very rough,
> >>>> but there is the beginning of something:
> >>>>
> >>>> https://github.com/jbrun3t/linux/commits/clk/clk-rate-range-update/
> >>>>
> >>>> Miquel, if you fancy trying it, please let me know whether it works
> >>>> for you. All you should need is to set a range on the clocks you care
> >>>> about.
> >>>
> >>> I managed to pull most of the clock patches in your branch and apply
> >>> them to my 7.2 branch (with a couple of tweaks). I then made the changes
> >>> to request a tolerance as you hinted (available below) in the two
> >>> relevant drivers: it worked as expected!
> >>>
> >>> While doing so, I realized the whole operation (set rate, set rate
> >>> range, get rate and verify) needs to be repeated almost identically in
> >>> every user of the "tolerance composition" logic, which probably
> >>> indicates that a core helper would be relevant instead. I had in mind
> >>> something like ~clk_set_rate_and_tolerance() which would do the
> >>> equivalent of my fsl_ldb_link_rate_set() and lcdif_pixel_rate_set()
> >>> helpers.
> >>
> >> Indeed, I suppose an helper could be introduced for that if we don't
> >> already have one. It does not even depend on the experiment presented
> >> here. As long as there is a user for it, it would be fine IMO.
> >>
> >> Maybe something that takes a rate and a ratio, like the duty cycle API
> >> ?
> >
> > Definitely.
> >
> >>>> Sorry for this rather long explanation.
> >>>>
> >>>> Brian, your series is what got this discussion going, I know a lot of
> >>>> efforts have gone into it already. I'd be glad to work on this together.
> >>>
> >>> In case that is relevant, here is below the code snippet which I used to
> >>> get my panels working after removing the assigned rates from the DTS on
> >>> i.MX8MP.
> >
> > I'll let you two discuss about the direction you prefer taking. From my
> > point of view there are good and bad sides on both, but they also both
> > work in my case.
> >
> > Let me know once settled and I will post an adapted patch series on top
> > of it to adopt the selected solution in the LDB and LCDIF cases (+ the
> > core helper discussed above, if relevant).
> 
> Any news on this front?
> 
> I don't want to intervene too much in this final decision, both
> solutions work and have downsides, yet it would be very nice to have
> these changes merged.
> 
> Brian's approach requires enabling on a per-clock basis (manual work)
> the users of the new approach, unless we allow ourselves to go for a
> brutal transition (I'm fine with this :) ).
> Link: https://lore.kernel.org/all/atjBBPgt72Pug6IY@redhat.com/
> 
> Jérôme's approach applies a bit more "by default" but there is still
> some kind of opt-in logic because drivers shall input a tolerance, which
> may lead to some bikeshedding on what is the correct tolerance in each
> case.
> 
> At least this is my current understanding, don't hesitate to correct me
> if I'm wrong, but I'd definitely like to see this moving so we can then
> tackle the other "big" problem, the prepare lock.

I'm currently in the process of cleaning up a sync_state series that I
posted that Sashiko ripped apart (as it does):

https://lore.kernel.org/linux-clk/20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com/

I'm focusing on getting this cleaned up, and to get a new version
posted. I'm taking some time off at the end of the year, so I know we'll
probably come back to a large backlog of patches to review.

Once I get caught back up on reviews, I want to spend some time to see
what can be done to address Jerome's concerns on this series.

Brian

