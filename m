Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02F9606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TAYYrNQ3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKFXinEd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=50gbufri26FuSZc9LI7LsRLiBRc4ns0KJkODVXdUjAc=; b=TAYYrNQ3Ta1DhP
	0ea0Ctof7GUGbx+r4kY9lU0lQkdxlxWGTrGQ3hJdsy8xHttAJvsRrqhi6XWr+llvx0UGStCDlbAml
	P3qUAfImEvebNxxd9ekhVJ7ZXDBaw9mkxgvdoi7lt9NkyIeDclm4t1iegZLmSEjxp1R3DT+ucpWu+
	NTyyrrq3JLRopQbHtsT1aRwUYAH6vAXkECSErMDhMjkkvPxmLXUhkm7LI6Jyf4ngqj6SpDdwWfWZC
	SYtiSRHVqVXguMcv+JKTjF7rNZHiev85+xVHaaGLcp/cgKJsgzY+RjyCGnbSY3xVxcNysqwdkanIS
	JDoIloFqmdzevu5FpPCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxlK-00000000P4o-3gor;
	Fri, 11 Dec 2026 10:22:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxlJ-00000000P4i-3pre
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:22:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4617A41AC6;
	Fri, 11 Dec 2026 10:22:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31F91F0092B;
	Fri, 11 Dec 2026 10:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984521;
	bh=50gbufri26FuSZc9LI7LsRLiBRc4ns0KJkODVXdUjAc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oKFXinEdIQ2xTXxQcYzosulzl8C+6awvmkUS4HLQMdKnVcajZcZ5NdsCoS/XSIX7G
	 QmLiSJLd5EJpS4wdcp2aZ79ck4F5XPIf4nqFLjRHpoAhmKlj4qyq3jh3N9sJzoe4Tg
	 l+HnLiYmjK3ehQiS/smn3V0V+lYW69w55UZ2esisDJc3exxsXzIRa+CDvBTaMp1RzH
	 /j1QI7XnEFLvQkrxnhZCWhlxs+hAutR20Q6qQ9+RJFA4jjqFgDGv5XS2ea7YbBjqK0
	 7D3veqDM6ZBmft7ixeCsPTxMKM3fc8CFdMPgiExvWYFQJcpIxzzSMWSjvgaAeJfgyH
	 oscc+855hZIqw==
Message-ID: <6bccea72-6f2e-4f98-a495-b73ca804775a@kernel.org>
Date: Fri, 11 Dec 2026 11:21:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net-next v2 03/10] net: microchip: vcap: index rule ids
 with an xarray
Content-Language: fr
To: =?UTF-8?Q?Jens_Emil_Schulz_=C3=98stergaard?=
 <jensemil.schulzostergaard@microchip.com>
Cc: Steen Hegelund <Steen.Hegelund@microchip.com>,
 Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>,
 Horatiu Vultur <horatiu.vultur@microchip.com>,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org
References: <20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a@microchip.com>
 <20261210-sparx5-l3-fib-tracking-v2-3-a267d9b3606a@microchip.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261210-sparx5-l3-fib-tracking-v2-3-a267d9b3606a@microchip.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jens,

On 10/12/2026 15:00, Jens Emil Schulz Østergaard wrote:
> vcap_alloc_rule() picks a rule id by probing ids from 1 and walking the
> rule lists of every VCAP instance for each probe, so one allocation is
> quadratic in the number of installed rules. Every lookup by id walks the
> same lists.
> 
> The id is picked in one vcap lock section and the rule is put on its list
> in another, in vcap_add_rule(). Only listed rules are checked, so two
> allocations in between get the same id. All current callers hold RTNL, so
> this does not happen today. The sparx5 LPM rules that follow are
> allocated from a workqueue without RTNL.
> 
> Keep the rule ids in an xarray in struct vcap_control. vcap_alloc_rule()
> reserves the id with xa_alloc(), or xa_insert() for an id given by the
> caller, and the slot holds the caller's rule as a tagged pointer.
> vcap_insert_rule() stores the installed copy in the slot, and lookups
> skip tagged entries, so they only find installed rules. The API copies
> rules, so the caller's rule, the installed copy and decoded copies share
> an id. vcap_free_rule() releases the slot with xa_cmpxchg(), only when it
> frees the rule that the slot holds.
> 
> xa_alloc() returns the lowest free id, so the assigned ids are unchanged.
> They are capped at INT_MAX, as vcap_lookup_rule_by_cookie() returns an id
> as an int. An id given by the caller that is in use now fails with
> -EEXIST instead of -EINVAL.
> 
> Add a kunit test of the id lifecycle.

(...)

> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
> index 675289001a00..4e833577ddee 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
> @@ -234,6 +234,7 @@ static void vcap_test_api_init(struct vcap_admin *admin)
>  	/* Initialize the shared objects */
>  	INIT_LIST_HEAD(&test_vctrl.list);
>  	mutex_init(&test_vctrl.lock);
> +	xa_init_flags(&test_vctrl.rules, XA_FLAGS_ALLOC1);
>  	INIT_LIST_HEAD(&admin->list);
>  	INIT_LIST_HEAD(&admin->rules);
>  	INIT_LIST_HEAD(&admin->enabled);
> @@ -1690,6 +1691,64 @@ static void vcap_api_rule_insert_reverse_order_test(struct kunit *test)
>  	vcap_del_rule(&test_vctrl, &test_netdev, 200);
>  }
>  
> +static void vcap_api_rule_id_test(struct kunit *test)
> +{
> +	static u32 keydata[32] = {};
> +	static u32 mskdata[32] = {};
> +	static u32 actdata[32] = {};
> +
> +	struct vcap_admin admin = {
> +		.vtype = VCAP_TYPE_IS0,
> +		.first_cid = 10000,
> +		.last_cid = 19999,
> +		.lookups = 4,
> +		.last_valid_addr = 3071,
> +		.first_valid_addr = 0,
> +		.last_used_addr = 3072,
> +		.cache = {
> +			.keystream = keydata,
> +			.maskstream = mskdata,
> +			.actionstream = actdata,
> +		},
> +	};
> +	struct vcap_rule *rule, *copy;
> +
> +	vcap_test_api_init(&admin);
> +
> +	rule = vcap_alloc_rule(&test_vctrl, &test_netdev, 10000, VCAP_USER_QOS,
> +			       10, 100);
> +	KUNIT_ASSERT_FALSE(test, IS_ERR(rule));
> +	KUNIT_EXPECT_NULL(test, vcap_rule_load(&test_vctrl, 100));
> +	KUNIT_EXPECT_EQ(test, -ENOENT,
> +			PTR_ERR(vcap_get_rule(&test_vctrl, 100)));
> +	KUNIT_EXPECT_EQ(test, -EEXIST,
> +			PTR_ERR(vcap_alloc_rule(&test_vctrl, &test_netdev,
> +						10000, VCAP_USER_QOS, 10,
> +						100)));

Coccicheck is complaining about the PTR_ERR comparisons:

  drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c:1723:3-10: WARNING: Consider using %pe to print PTR_ERR()
  drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c:1725:3-10: WARNING: Consider using %pe to print PTR_ERR()

https://netdev-ctrl.bots.linux.dev/build/cocci/results/948949/

Is it possible to avoid that (using a temp variable?), please?

I think it would be cleaner than adding exceptions just for that.

pw-bot: cr

Cheers,
Matt

