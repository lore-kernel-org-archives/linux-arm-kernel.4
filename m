Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A73606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Idh69wpW;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BwXiYlTy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=; b=Idh69wpWRv8d1Y5QvjSi+PX99J
	laROsWnFLnVpMaaXnBjbxX2Z4NILDqZNc9nzQO8t9AsZPpafryIClLJlEajIgX1qw97x/MHbGgjL9
	oNO8Nrc2qBOzAljhiX60xfEhSzXi+WArAnmLdhMP7M/W/JifRAHfXA7holrfqz//Z5irqjFzjaObg
	hjuu814bKcExLKSRiK1ZCSwpqM5z1ACxmSUiMrBlgNMzOeDSfnpO05DN+96nBtu9Z9VoTCHr+S6Pc
	p8OBO6nWcobiaROxDyzSVgo8N0/4QlAMpF9q3AhGJYL+U902aCnLx8zPmNPFEbQQaCElJ7NgU9wSg
	kgHO2MWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBAU-00000008ewl-3elm;
	Mon, 14 Dec 2026 18:53:02 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBAS-00000008evy-0sPC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:53:02 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c55ee895fc8so312132966b.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797274377; x=1797879177; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=BwXiYlTySoHVFcgSOPh0amlk3j8+eGnBxtnoHXcMnOF+nQM7b3gIwYwwUfPAi+xfWE
         NtqAmhHZLQNKmPYDDseHnNjaihIpkh/ZyPO0/oRZrJFs/i7/nXTgDEisdlObgx2DDzPz
         32t+fnb6Rnkac6nwRB0ilQx75sR7BHTxNzZfc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274377; x=1797879177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=J7Ez1U9V4lGk3NHZBkyj/f7LDmA970W3qpKR+8FyZQ5s5oWNg3JFymMaRktRNhRmrw
         T7385eeW8fl+tCVO0GRGizWbg2GZfu1mqcYvuy7M338UG1unBkWJAh1jys1a1CmqUUEo
         s6Le0rNkP4gLmzw3O/WmlumJB9cGu/GfEqxioI5N2Nubmi0xee67zZM1rRAZrHTCTDZj
         +Jt7SnyngfVWidfUDhi1IYGvNPMqbLQze/wvP7OxYU9Apa3x9OPrM6Wiaa/YD8T3gpxT
         JTHQVz6BCsJB+gUgxs9xNtH9jQDF1TKyuCd+YV1frQPpQ9WSKJtB9ZhjZUvf/bN+70to
         gICw==
X-Forwarded-Encrypted: i=1; AL+hErHzLgqfq3dRrsKQeaG/ozP4HBsXJ27LvYjWYqTWqT/BJoA9TgXc0VcLHEqUl86ZDzBtT8UBt7tkTiNxUVrq0bAr@lists.infradead.org
X-Gm-Message-State: APuU4Z8R3ZD3rBdZF3yV3iDWMx8q9F32U8M8CBTipWujdm6itFiIqpo9
	o8rkU8zJuV8fGIliKZusREESHkgsC+xRE3OH89C8jK0C7vSd0DmGOpA0fwEI8GA3e6ZYf29WMDv
	1Bn/yk2I=
X-Gm-Gg: AZFdTZcXXFYYnPajL38xVqW06G/gV17tXMjYWKKAmngRlyHtLn640ZYA6UzcE0IRroe
	5JAraSnC095wmQgj6ZC2n63QIpE8wi8vzEUrwoUVrTFTgw56bRH/1WexKUkfKflhWFkieCutrKn
	85oqlPxOKhLcWkbn+MI/52amSJOK1JKY55ji2UsYRoBzsZKca1U7bf0FGbcqYn8OH0yxMDf1+y1
	7ktWoeepFj5lPogtDiCJOlylcf4bTrjfC3sE0IBWb7wnEw1U5PnBKFyAJ94j7YkJy+JBVAzEGby
	Rels+kEJSFp0BBi98fkGH7u/FTv9/y1NYdpvagLn9nX8LWgUXsNryPwgcefakF4pJW7DjxIreBL
	iJDJHnfaQTx1+dD+tBdHj/82EsGNPD8Hdiof+EzKGfibPcsQsoWhlP5oRUGGamF5G/ua/LGyNl6
	dvbV+3pezuvsjSNaLesFpeXpqtGe27FxCwqDMx6aIcpWs7DSw7ceyVneNMiCEHNeFiciplroiwn
	Cp5nvvT8NBimMBc8Bp+8hm56EDo4ANQr75Xg59UfborpH67bssON8tIIiOqFvTz/+ql6ydIpgUk
	uugbHos8Tzx4AZb7EhV8pOaaX870TG8Ct+/f+AgiUZxZpdPjItKe8xlr7VetToRXwzgCr6wrQsU
	X8eM=
X-Received: by 2002:a17:907:6094:b0:c54:9fc0:dfdc with SMTP id a640c23a62f3a-c55f38263e0mr504693866b.16.1797274376783;
        Mon, 14 Dec 2026 10:52:56 -0800 (PST)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com. [209.85.218.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017892c4sm213324066b.23.2026.12.14.10.52.56
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:52:56 -0800 (PST)
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55ae474103so551074566b.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:52:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHcXL29psM0NJ4j/cI0XnpcijhBPbzupEzw29xi15X2OKPYmhiDooidUHF7QRCgLcF55wESrnagwn6k+d7v9DHQ@lists.infradead.org
X-Received: by 2002:a17:907:c490:b0:c51:ab6:1c73 with SMTP id
 a640c23a62f3a-c55f384cea9mr466715266b.23.1797274376076; Mon, 14 Dec 2026
 10:52:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 10:52:39 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
X-Gm-Features: Aa3M54rod09SwOamxAWp4bzvJZxeybNbDfk6rOZy_4JsSLVgURuXPOSHPsjFtSA
Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_105300_332935_AAB4B347 
X-CRM114-Status: GOOD (  16.32  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 10:39, Christian Brauner <brauner@kernel.org> wrote:
>
> I'm not attached to how we solve this. This was the most obvious
> approach to me but I'm not a lockdep expert. So guidance welcome.

Honestly, I'd prefer something that works on a source code level
rather than with lockdep.

Don't get me wrong - lockdep has been an integral part to getting our
lock ordering working at all, but at the same time the whole "test at
runtime" has always been a source of serious holes in the coverage
because it only gets those common paths that actually get test
coverage.

So it would be really nice to have some *static* checks that don't
depend on particular hardware or configurations.

The whole "lockdep didn't know about X" is just one random example of
that kind of lack of coverage.

I wonder if we could have our automated friend simply build a full map
of "this functions XYZZY calls functions A, B and C while holdsing
locks X, Y and Z", and then just generate a complete lock map across
all architectures (and all drivers).

And then statically see "look, function Q  does a user access, and it
was called from P -> R, and P took lock X which you should *not* be
holding over a user access".

It wouldn't have to cover all locks - you wanted to mark the
particular locks you wanted checked anyway.

Hmm? Wouldn't it be nice to also catch those random ioctl calls that
nobody actually tests because they are special cases that are only
used for some odd thing that isn't run on the test servers?

              Linus

