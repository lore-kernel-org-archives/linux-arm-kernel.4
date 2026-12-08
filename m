Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB230606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HFtVhXyt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gq49V+wX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qurPK4UPbOlBcn94gKK699Lqr/JSl0piigSqK99AyVo=; b=HFtVhXytWl66fX
	jFPXUHkgSmgW+VrRn0EjGAA6SY/l5eSc3UF4F8PBYcFlTUwfJIiQikkfYpuu7OuA+WEPdvy82wY3i
	LWeimVIYMjEXTfIO7B5vExVSqn8fQGyB93J98jWsdbgnc8pdSio903B1yTqTn3k5K4eiAO9MCAjo6
	dt0W6JTJQNwK9ykEkt/kz8JFgBZnhy1bU+6VFtdK0wxAkCFmWnypLqT5DOmSnSH9lcmqzjYkrnA+j
	dwM5tcrEc6kcMQs0OmWcVr6hkIIKjKbVCbtqQBWUC0cj2WjS985Vv1zLz541HFjxmji/DDpOxobQ9
	S7Z72+lXIcVHclvA6RVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax4D-00000009OjT-3EvY;
	Tue, 08 Dec 2026 15:25:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax4C-00000009Oid-1zkL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:25:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5E2262661;
	Tue,  8 Dec 2026 15:25:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4413C1F0092B;
	Tue,  8 Dec 2026 15:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743519;
	bh=qurPK4UPbOlBcn94gKK699Lqr/JSl0piigSqK99AyVo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Gq49V+wXHUOUGu/ASowpDVD1qz9smyShShkeoTyZxsS+TZqKXrPunKRolhkQo8HvW
	 95CGpxYIVkdhPaIewDXcjlhL4P0aK9rk0sJmE7s+CqVBLZTuHl1GH9unTbixVXXbpv
	 argp6k4mmBM6WFy4XIiCWLju3wnDPdKT85Eh+lx7I/3ncHkCJCWwNMZD/32CvWk2Ie
	 3ndd4h7x14LTbI+DVt3ZDgrbgaghTVcAY4VvQwXFBcuH+mBPkB9j/dnr2Lp7SOQqaQ
	 nJWaVsiEpQLdNkAT2mjZh17sOlALUL2rTks2GbaSelbGLVnQ5Q5d93TTR1vNcV3Tut
	 qkKpRlIfxqj2g==
Message-ID: <396d1016-0367-402d-bfc3-c8e6a6dbbf88@kernel.org>
Date: Tue, 8 Dec 2026 16:25:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before enabling
 QMan and BMan
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: Anthony Pighin <anthony.pighin@nokia.com>,
 Madalin Bucur <madalin.bucur@nxp.com>,
 Claudiu Manoil <claudiu.manoil@nxp.com>,
 Camelia Alexandra Groza <camelia.groza@nxp.com>,
 "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 lkml <linux-kernel@vger.kernel.org>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
 <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
 <1e16caf1-c4ee-4af5-bcf6-5faacd987703@kernel.org>
 <axfUutZFkegEAACs@lxl00025.wbi.nxp.com>
 <abb8117d-a482-41f5-83a4-a2b54f1fd771@kernel.org>
 <axgbZ89BgK-8HrC5@lxl00025.wbi.nxp.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axgbZ89BgK-8HrC5@lxl00025.wbi.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 08/12/2026 à 16:12, Vladimir Oltean a écrit :
> On Tue, Dec 08, 2026 at 03:59:08PM +0100, Christophe Leroy (CS GROUP) wrote:
>> By the way, looking at all the discussion around this patch I understand
>> that it shall not be applied as is to soc/fsl tree, right ?
> 
> Yeah, the patch is wrong and should not be applied.
> 
>> Summary I get from b4 adds a Signed-off-by yourself which I think is
>> unrelated,
> 
> Yeah, this is because I pasted my own patch inline and b4 picked it up.
> I've been told not to do that before and attach them instead, but here I
> did it anyway because I was sure you wouldn't need to run 'b4' on it :)
> 
>> and I also noted you rejected the Tested-by: from Anthony, which
>> is also weird.
> 
> Yeah. In context, Anthony's Tested-by could have been understood as
> "I have a bug, and your patch fixes it", which is not proven to be true
> and will take a long time to tell.
> 
> Given the time frame given by Anthony to reproduce the original problem,
> what I can do is resubmit the bug fix anyway, without any claims that it
> fixes his original problem (just the problem that's written on the tin)
> and time will tell whether the two problems are one and the same.
> Anthony can resend his Tested-by tag on the change for what it is. OK?
> 
> Then there's the other issue I was working on due to which Madalin CCed
> me - QMan PFDR corruption - which is in the same state: I found a bug
> which fits the symptoms, but testing hasn't fully confirmed that with it
> applied, QMan PFDR corruption stops. I'll also bundle that up and wait
> for time to tell, OK?

Sure OK for both, for second one let me know if you think it is mature 
enough for v7.5 or if you want it in linux-next for v7.6

Christophe

