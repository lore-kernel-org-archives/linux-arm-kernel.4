Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D1D606AB39
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 19:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EDMInhLL;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=IAaPKRxN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=; b=EDMInhLLkTJDvo
	hzWExLIeT9nX51fhF2PaXtqHiF2sH09NbVv3zIE+A+yBXdQ281wxwuq3qnKfERDyM8unj65kT+BHf
	bbOVvSUdkVGoqDaXK2bWFcaDhJppPwdzteyAZoVKRPLfbqldPZ9NL+aNd7GmrBAnVwzTq8RgnigXG
	XBcTExbqYQxTfzRmMZgXaJNXfmQ4hYeyFPkOOjI/fUJRIL1l8rmcDn/trAWJfsDbXVrDE3f/EghAe
	6V+LjCxXkKirRz+zwoPXF1iG7tpfH6LLXRpmFqRAFz4ajbWTB99SQ2yU4ggI3i4KjpLCdRtZ8/3+f
	WM0CEhb+WXOKGfGd0BcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfihA-000000094Ei-36aJ;
	Mon, 21 Dec 2026 19:05:16 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfih6-000000094Dt-3ymD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 19:05:14 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so637133a91.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 11:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797879912; x=1798484712; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
        b=IAaPKRxNF6WJMEchCc2nXSMbEnoPqG79STn8rVKcYoUouwnSRFDWpC6tRjRJrOO5pf
         q+L2hfGkS24DjtsYg/gLzW44N440f85Puc691UQ7gIE+M4e5ZQG1QjAHwbrBu+HfG03m
         XWZOhbafoX1sIRCoTw45lbCrldAETGPJPbafnIkdonmJdfqfAH2RNokCfTjIYwoQgFWK
         s40H5o8jhvkJ6MBSV7BiX2glkO3DDgGoG3jxGXm0HLHegfIS5aBzXRYIiW+QC4bciHuj
         wDz/SyzdjJfLankPUTTGMKZwsbds8IKoMmzFZGpD/jYerSPLqA3alvRzq2sbVLe6LEXu
         WxpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879912; x=1798484712;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
        b=lM0/R2qWuxAqYyzQOw6DEyEQ3DVteUra1mDDhERH9uLzUND7MRCC1DDwi8qBg+27fN
         Q4pcqkaO5DyCA1IIStVimJufvuy0E9PLrPrAxVrymJuOOA+TiHcbokQR1ofwccIbGxoP
         wakyScJyZmajk1mK9Y3B+ofMzhlPGXY0ZgfU8+lUq37sYgoH0iUnS9sW+H5ihqTvrOs/
         Zb/llYMI4vdMpXPxrB1t+IZ1tnEo3Ei8cfBd9PFTgYBnbgU0IDfdkZermL0Rgy7Bzorl
         LbrF2TOHyturGF+sI/0SPYjwxYCMl6T9JTMlmPoiWR+y6fUIVLWgk7OJEn2tTTo7wuHZ
         75vg==
X-Forwarded-Encrypted: i=1; AL+hErFL2Ac3nExNY68wAxW51zenr0wLB4t6iaznlxkKgD6oAxhLd/92lC75HRHjuyYE7hlhwjt5q/NzvTXaAjP0iMkZ@lists.infradead.org
X-Gm-Message-State: AB4q+uEUTFUT/yAiPITq0i8Aflcn7JtVIE2att+iFjcXuVTw8gKdemfR
	s2xvch2wH0n2FTvfRTI/moU0PsUCHuRbPmqGxaY7GsPP7g3fnP0pmTo6bCLTZcz9Uek=
X-Gm-Gg: AZFdTZdRzOQfJ7ixCZr/u/jX52+AbnOUghOTq+Le71hvvmF6hvvD0ZQ7ajMYuy06T6F
	092UzqzcARJwF/KspefzLn8hoHCNFyPoxK6tVnACKdzP4DPTPKHMyoD94iv50gH9mGcYP4RQdXO
	+jjEQUmdu3wQkbb4ZGneR1BJofJ9rTPUjjk0Grv6djJXXS4W2UlXyHAZMPm3XlGfUfNEuy09aO0
	fco8MZN8R6A1++ckJhMeWm2rMpGYuShDf8H5sVAQRHqZuJqrI7W1uTCOpoDkElhC8nfrWiD+x4g
	syjbpIerMSEB/LBLaAyj4orGMQZHQzint3E+qsbr0f0qnULHx/u+ATAJyFViyyKJ+9mzgvRqDwq
	7nAyu6QuCAANvHXsTCZVE5IhoVUrh5cHm7pceNtJFhM0KtOlXXP8XkhBRNXzoTFe9CwxOl+/vMC
	nArsxe2c0pk6Lww+8RrX78aI9i22U3H4KZQgzB2yYn2oi1ei2eYee7Rgn72cFFBgLEEgmBzx7lS
	Aj/Tc7TDbS83sW1/h4EviujGnvqn7IIYCSjL0vG53rWUygwSxBqh6Xi6+znfgUrPIOdSQgqnhWd
	vO4eAz82yAoROhY8h20EVsm71TWHucIXQNDyEiF/G8hTkQ4Vjgqe4RPqMXSXwNDrcwrgfkmTkJQ
	13cAtsYQV5HB6N3+z
X-Received: by 2002:a17:90b:5404:b0:3bb:72b1:2446 with SMTP id 98e67ed59e1d1-3bb72b124efmr4030092a91.51.1797879911995;
        Mon, 21 Dec 2026 11:05:11 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a9a72c6dsm13414706a91.11.2026.12.21.11.05.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:05:11 -0800 (PST)
Message-ID: <544085b4-e743-4ac4-bf89-7b1ac2599ca5@t0.technology>
Date: Mon, 21 Dec 2026 12:03:45 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames
 on AF_XDP Tx rings
To: "Temerkhanov, Sergey" <sergey.temerkhanov@intel.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
 <martin.lau@linux.dev>, Alexei Starovoitov <ast@kernel.org>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 "Karlsson, Magnus" <magnus.karlsson@intel.com>,
 "Fijalkowski, Maciej" <maciej.fijalkowski@intel.com>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>,
 "Ruinskiy, Dima" <dima.ruinskiy@intel.com>,
 "Keller, Jacob E" <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, Lorenzo Bianconi
 <lorenzo@kernel.org>, Ankit Garg <nktgrg@google.com>,
 Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-20-gsmecher@t0.technology>
 <BL1PR11MB549322F3FC175FD676F531DC805B2@BL1PR11MB5493.namprd11.prod.outlook.com>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <BL1PR11MB549322F3FC175FD676F531DC805B2@BL1PR11MB5493.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_110513_620274_32D479BC 
X-CRM114-Status: UNSURE (   9.07  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sergey,

On 2026-12-19 05:34, Temerkhanov, Sergey wrote:
> It might be worth checking whether these NULL stores can become visible
> later than the values for the same slot that ixgbe_xmit_xdp_ring() has
> republished. On some platforms the next_to_clean store (a plain store at
> the end of ixgbe_clean_xdp_tx_irq()/plain load in ixgbe_desc_unused())
> may apparently become visible to another CPU before those NULL stores
> are.

Thanks for the review. v4 publishes next_to_clean with release 
semantics, and uses an acquire in ixgbe_xmit_xdp_ring():

https://lore.kernel.org/all/20261221183927.15351-20-gsmecher@t0.technology/

KCSAN reports nothing on these indexes on an X520 (x86). Still, we're 
retrofitting ordering onto code that was written partly without it, and 
the requirements aren't obvious to me.

I believe i40e and ice have similar issues. I care most about ice, and 
will tackle it in a follow-up series.

thanks,
Graeme

