Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108EB606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 21:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xsd1hqUD;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=JQy0OsAo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=; b=Xsd1hqUDOsqdWg
	G94peQQ9+xCSYdEnM59pChLqAA8BsffYKNubS8jpNyNZt3K4UOSaTkovPB4OC9dQDdEz9iXLymf/F
	C4WFux58HAYO7HRc4kK3hNafZNKqNoXwvagPKG+z9RgS3fZHnJfeQGm/aDcmisg8uN3YFyD2d3FlA
	tqQQoUCMTJ95WIlyTODH5lbmD6jPNCaFR6Z/CXj0qqysUsSSuIVYF/ALAbu1W7LRap0hT9FoXK9iB
	Lr49lqw5f1i56o69Qt4jRWSzrVWdI5aPg2fgW+RDJrMH6YOv7KSv3lGTbSSoRDuMh7Nlg5bK8s7FE
	7EZsSIsJORIapA1CetCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefPX-00000003fxJ-0pZi;
	Fri, 18 Dec 2026 21:22:43 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefPT-00000003fwv-3FA4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 21:22:41 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f037bc348dso17590025ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 13:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797628959; x=1798233759; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
        b=JQy0OsAobP16jXYo2infZZepft589gJ0TGnJhx7DHhxnBdlj4OEHkicKjyq5Px110m
         Y6tfHiizLZvSAPFuyBealz0iNttF7ZLmTpeT2Qng2/wYKCH4+3zyH/DedaTKC+oYQcSY
         +WIsHK83tbWy3mR54qWjLetIGx3DrF0FXNOOQQoiQJBgqIjQV92WZJn5JW6rVz5FYWZi
         9zMgVEx4rhTzqv5b+b5YNaSoY/AsO80C0BNXgcMM+QW4VimZjIorVemtPbL26h4Pq/T2
         HfGbR0lmH4swCtr8UaMMXK980XE01qpAUWV/fhTKqwDEUUY1JcvamgcEwFORjbe+WIbr
         PmZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628959; x=1798233759;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
        b=xRZLhYeuxNd2QdW2idQzADiDLjgG/Ur8vXA8jFIYy+/FDe3OBAaGQlrRQuRNOgWVBQ
         mrVtYS4dlP20MzUPTr8KaEDV0lP9qXbslKj1XYZWyq4D0RT0Tf6Hn7N2KIdzUWz/pOR+
         XMTgchoO6xcgvF20Xtuvp52fglljDlGoj8F+VbcWBfhTchU5sYgZ7Tv2PggB5AM7fvne
         0RSc0LYeveC61NRvBdmPTxzT6WacCbt6ko1LsXCZ3K62b9eglI0pVleoa3uhHFMYY64b
         qX4SnOT3/RqvccrBDoogkw/5YIN4DBNKWkeumxFVxdbPX2IyoxT4NGNGOCTRJw52+a3k
         cu3w==
X-Forwarded-Encrypted: i=1; AL+hErF476ilpCLdcDwMm6VdZ+Bnk01bGM7UZi52nh5zb05H8ku1iGGcixUGL36ifAKQJQ23btDMkU53JPQp9TplXzmM@lists.infradead.org
X-Gm-Message-State: AB4q+uFqsDqeDDvo9ODIqGB2SWdKDNx03pzwF/e0IAB+ZzaOOIMFdZBK
	ZcTVrBSe6QbZyqxGCcNDtWWAzipns12JdGdsekNeTAJAYPvfTavBWJv1eQLXJvKPMfE=
X-Gm-Gg: AZFdTZdjtKMlHmDwC3F+FpGIOJzlT29TgNx+cbt3CjpFBCY6EIiGaLF5HhU6e2zbT/+
	w1UZObtl5XeQoveDfXM7up74Wb8aFu8ZWCpQ7jJ5WJr5IXqmjQCWXgPUw51mQ7L/SpyOZzjvvXk
	BsB+Megps5GC2voqwAVj+4fe6jbCDKcuDGV3LI4xRpo79YtiUMI5oakTPPHL5dsKyd3O1M2ZrCJ
	EdUdhsug6Qh4okCsX59w+tvPa0mq9XNPbYFoGYoY0tJQXobDp1MD6chnBqj42GOLTfqrZjR/Zs8
	+ILGwQoF5vgJHQr+yRdJp3ttHrsqpBXB6avki6+rygxuRs3uuf0vf7gpfUgmAzGAztPOcIHaxss
	YqWINW7kfjyaAWNx6ncnbvIKIS1L+v2zhzuybW46y4oB8pZqnNMcQ6dmS3sDvG/S0CC3btD8aKL
	sxq1kWiKGB/48hQFEP0FixQ3/quJPwkorsbUw5wCrciBck5OB/Tl10S1fDCtKZVdbNCdUB6LanR
	5ySJjWab8nhW8FykNOD5PpAuRh80NpKe/Cb5YYb4t7OlKc3uEYijBjnXqVHZow3V3Y5PTx52QH0
	gAzemXO3XTm3IKQDQQiPeMuJs3oz7k/doNtC0/8rzxopxaGBp0dme2qFLito11fNYpQFylaVKV4
	tlthzEYBHBaW2h6rT
X-Received: by 2002:a17:903:32cc:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f56b66a378mr28863545ad.43.1797628958760;
        Fri, 18 Dec 2026 13:22:38 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6ac6sm101932605ad.62.2026.12.18.13.22.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:22:38 -0800 (PST)
Message-ID: <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
Date: Fri, 18 Dec 2026 14:21:10 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy
 XDP_TX fails
To: Joshua Washington <joshwash@google.com>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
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
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 linux-arm-kernel@lists.infradead.org, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ankit Garg <nktgrg@google.com>, Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-17-gsmecher@t0.technology>
 <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_132240_187566_6A1D324D 
X-CRM114-Status: GOOD (  16.39  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joshua,

On 2026-12-18 13:40, Joshua Washington wrote:
> On Fri, Dec 18, 2026 at 12:30 PM Graeme Smecher <gsmecher@t0.technology> wrote:
>>
>> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
>> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
>> copy is leaked. Free it.
>>
>> Compile-tested only.
>>
>> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
>> ---
>>   drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
>>   1 file changed, 4 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> index b4dbfb1ba39b0..d40aa660325ea 100644
>> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
>>          err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>>          spin_unlock(&tx->dqo_tx.xdp_lock);
>>
>> +       /* With zero-copy, xdpf is a copy: free it */
>> +       if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
> 
> I think using the mem type here is a bit fragile. It is mostly
> coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
> when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
> its own problems, as pointed out by Sashiko in v1. I have some fixes
> prepared for those synchronization issues, but for the time being,
> perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
> cleaner?

You're right. tsnep already does this, and both gve and icssg should do 
the same. I'll switch over in v4. Are your synchronization fixes coming 
soon (and should I wait for them?)

best,
Graeme

