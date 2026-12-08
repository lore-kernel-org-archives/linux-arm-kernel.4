Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33BE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=peaoXZmZ;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=SfTmG2OT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sNBj1prO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VStTQI9tqGb9dh0NODIIkiybvwFHmuPe42Wk2mhIbuw=; b=peaoXZmZkXZX6i
	ilVHF1j2b/5BmdAMTFdWPKp2H4hWwXNfdF3AJvxvgtiNROZG05rPjMOw30wDoyxwcC9a9wcAWDl/t
	ZrhEL/+LPYrIGVpynPCELgqh6Z1T6RQ6FbZgisvWeB/kvzQTZ9BmuciB6vj8sCBwPi7aZRG77cxwZ
	OXc2gvIy+XpFQtO36+cl0nxMmHBWedXIOlNYxI9yVUfZsJjS97ulaadPpPG//QCsnfeMznIDngseD
	WCUepurxMap0at7HqFk5gCMacCSZdD6ZyfKdjRuSwO4R1/tzoMul7NJYzzurbMYwW4qOzIFtOS1H6
	Zfzpj+fT9LIbxYx7OJoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaw5e-00000009DUb-3QBx;
	Tue, 08 Dec 2026 14:22:46 +0000
Received: from flow-a5-smtp.messagingengine.com ([103.168.172.140])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaw5T-00000009DS3-481j
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:22:44 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 6807A1380294
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 09:22:34 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 08 Dec 2026 09:22:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796739750;
	 x=1796743350; bh=VStTQI9tqGb9dh0NODIIkiybvwFHmuPe42Wk2mhIbuw=; b=
	SfTmG2OTDHRGh+HWpbSUvV+PFuIr1w97xQD0cY5ij/Br67egvS7355dV09TCOqLn
	UY7C68i7rJR4+Ki3Tv0+kjDHO7QdIRY9OCPnoUg8KCeZIOObxnwDUbdYB2nHiCKL
	eYNyaoKc2X3PCBsInWN6aSkIkRmLpK3BQzQnUgK/IVgo6iColZpLl7Z5EYgEbOzS
	qktCWu69b8D6n63veQw71l7oVk/Az2sJzRoZGhgyvRBn+IYa2Sc3JgWb8MRuSieK
	eUWPBNRvzwRNiyEEHHXwmu22GRoPRXeDcFG+4NbEyVMeQrXsHM4ZYc6m2Lsq/Usr
	SULDNJRhBoRsgPp8lNhHgg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796739750; x=
	1796743350; bh=VStTQI9tqGb9dh0NODIIkiybvwFHmuPe42Wk2mhIbuw=; b=s
	NBj1prO0Rkup6WOnML1vYNILAtxyhMZppy75t2qdFccPTF2ZkjpMgCC7BsCcjXvh
	zhpatg0piCk3RUDqESYaTLCvLfdifa+CWYOqot1stzkqeOpS2lhmdjnWunvv4gSr
	9Qa7AG+EjpBsbGNvVZG0EIRdM+NZAPr2fjGVG1w5Xd1Fd3hjfRN+BiXWUQkH+BgF
	/Wp9PgzefsiarbG8qgNeMziU/B+6tWfDzIiXaVG58WL7J1y6uF1l2ejXvyGEOpgz
	bLJQ55IuGRk6gxCJdfL1jMvKKxWXSSLbT0mvdmytlZXSdipKfyGn+o1O0OJVUS+h
	cV/hHLsSWq3GoTiXuLkPw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796739750; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:dLzphbhAqIsKU2wVxFgRUYBziibISODghEAZHTaK8S+u/q2
	TTwpi41X6mN/fywuf2ftTv/JJUEucNRIPL45FoU/sm+n8pMYfsyGHGYn78uPS59Y
	Hr+c/ktnAk4Or8NdCIiWSn0Phu0s3iyaDym9UhIvBSHzXbohTnsb6iQ+RoqxFUn2
	KYTCbR9dGXD5qHVlz5tuQ1McvNsEk6QtYZpdK08qb6VDeokZLR/eHF5e4xqvaOLO
	T+c3PpZDH+pDFaZpqzA5d1McJynFOeWe4jMCBOu1PrwpOU4+BJ7Ta575Wszo3K8S
	670ukdmITr+NRMf4+AF6XmV4x+LwYs9u6fBGyHA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iNFH5gxknUzCDkXjuyRi5wpSixATMbZcguQsnfMMzAw=:PxFn9JnfRc3eUTt8na51w4IrHSRIysWjWZZVwY5SZS0=;
X-ME-Sender: <xms:ohIYay9yp8ZRAs5rM3L-lF1HrH8U86MkuLVULRdIAe45nVS8vkp8TA>
    <xme:ohIYa9irxOaQYNsFnH2NGBCqAimpKYrqhxzcon85CUWAEUN24r1Q3pPEFLo1TabNS
    9nkmmXGhNBqqSPI9MjkxjhmLvwsDY4khksv1kBcE89ROQWFJFJjJ_qq>
X-ME-Proxy-Cause: dmFkZTEXc9QdNyJsCfsoMh+l3BzWzMyv9LGZZ7k+BpjKvHdCPmTyPsKiDzotJz1cyRKCDR
    uCAnQHCPQUV3esq0Y6Ho+1BwsjCTK8OdQqJOV8ZuJm8Ti2xKIubflv6LIgReTMa39/iZKt
    NmsOOuuiJiqCMx7as4zhyCEO1fE68/UpjTq6ft4NCzvt0EOl9t7rMXsSf9W4D1FJZi2Bl8
    D7OFKEdPfi0KXZfl4wxKVKZIsFrt9UUtk62mGIrcM5E6/dHSNvRcTxUVPLVmJ24EtM/Nvo
    Km4r0GXvZUlJjZWgMgmtiD50sUGu5BjZ1Ud3pqia040Cy1PsciDQd1RCdTzrmBT25O9aqm
    pZS5eUmiuPi5FagvgLEHIE8zgRljTo8g2jQ8VKcVzEpvr/updBYCdlzOwo/XVOcB8xvvJq
    qL12M88k3alfpfNWMe/ogUZMyd7TvVuttCPCzlLaNOhDAfZsTugL3vJ3u1U2hbh3VnieAm
    iCHbk6utsEDsJLjiIMPwdJB/jIFYm40G561Dr64xnly12MX3q/wWSQ/Qg3+jG9yOvn76V4
    OEcjNB+vMDazi8a0n3er+sEl7YH/YaLsmiJ2PuxP6zVlbXy9ISwHqg6SIf+jimRg0ijUFV
    CBPv3lXF51zx29TgP9k++Po9TPA0DW2YVmpsE4YxOTS/avc7XckLG2qnv3Tw
X-ME-Proxy: <xmx:pRIYa3UL9WekuyGdeNSd9SfFO7f6wqOKsgEs40l_qIqlPy09y6_blA>
    <xmx:pRIYa3vQe5zbkbQfC_z_oOsciaNIqYqYUP4yOCGeV91tbN2keZiByw>
    <xmx:pRIYay5UA4P0loxOzUy8-g2a5t8_4_qbyoO5566FErscV9zQgwO4VQ>
    <xmx:pRIYaySq3pZAp7M7Q9ajK_WkTWp06ohbU5dNY3CgUKnm5YzUUJePWQ>
    <xmx:phIYa4Kl7LDwDzxx0L47EL37XdlHzeAkIRnbtnM3O5c9s_0q6rwqjK3U>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C3B0CF8009C; Tue,  8 Dec 2026 09:22:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AKtIxnh2bvN-
Date: Tue, 08 Dec 2026 15:22:06 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Ulf Hansson" <ulf.hansson@oss.qualcomm.com>
Cc: "Geert Uytterhoeven" <geert@kernel.org>, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 "Danilo Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>,
 "Saravana Kannan" <saravanak@kernel.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 driver-core@lists.linux.dev
Message-Id: <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com>
In-Reply-To: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a pending
 sync_state
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_062236_483772_D4F4BC02 
X-CRM114-Status: GOOD (  20.78  )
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulf,

Thanks for the update!

On Tue, Dec 8, 2026, at 14:18, Ulf Hansson wrote:
> The message that is printed when a supplier is waiting for a pending
> consumer may in some cases be misleading. More precisely, when a supplier
> represents multiple providers that share the same OF node, one expects that
> it's the provider's device name that is printed, rather than the supplier's

... the actual provider's device name ...?

> device name.

... than the first provider's device name?

> Unfortunately fixing this accordingly isn't straightforward, as we don't
> know the provider's device at this point. Instead, let's improve the
> situation by printing the supplier's fwnode, this should at least avoid the
> confusion.
>
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> ---
>
> Changes in v2:
> 	- Moved to fwnode instead. - Saravana.
> 	- Updated commit message and added Saravana's reviewed-by.
>
> Geert, I didn't pick up your tested-by as the patch is now using fwnode instead
> of the the OF node. If possible, please re-test.

Same result as v1:
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds

