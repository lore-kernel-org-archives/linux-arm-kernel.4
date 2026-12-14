Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADC0606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dqMyQcQ5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8RKjYuz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=doQCCtYLTOymync3fla0jB7JfEXKc8mIEPyE9a+D/Cs=; b=dqMyQcQ5ll84jldZysxFuTtHw7
	xapst85pnTDNjtTW3fZGi7jbPGKpx0Xk5yMS4oQWj+cRcBMo2b9wqG3uOgDAW1I5pisw1Cxnb3ezt
	IgS279NlOABGtBIHr9AA6aqGKJlMqXEubxyQkLL4ysMiVBtel9W/ayMcIhKkz2rcU/1eN9NvxbqMe
	V8DV2B/xMa1BCZb7LDagNrbyG5HRc/oxGyLG9ULJYmzYArwJAa8nZKjKrnwur4vdqqHpf6FbiBKv+
	hvd3a+oIOg/FPDQwXPusNY0U0HT72CBmhWNCY6GEi1/yZhznMQZ6tCPSJsEzwYf7FBSLPEr0DLl9/
	gcnlxCHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAUZ-00000008Sf5-1SCe;
	Mon, 14 Dec 2026 18:09:43 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAUP-00000008Sc9-3pgt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:09:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5C53462340;
	Mon, 14 Dec 2026 18:09:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1761F00936;
	Mon, 14 Dec 2026 18:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271773;
	bh=doQCCtYLTOymync3fla0jB7JfEXKc8mIEPyE9a+D/Cs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H8RKjYuzYqvjchNtuzjdk1VuQzHaXczDLGLJF2vDvTLNySOLEGyfpKKvpZexpTBlF
	 X6t7H2mQyo/WAFDkeaYTFtbxXqL55KhTvEGoL9HZcdeyYG0okm0KjYXA7b6K2NWKSf
	 QPDDbN5C3vX4CxybKGKv7fLKVH9+sKgScBj27VID85xLhN5+/afYGrYebKHm5/eLOH
	 ub3W1j6CMaOvDpINR5S82GT4pzqv5XIO+Vb6rnqBAmzkQJj4hmZxLlYC5H+sAuUJ+d
	 aAoHODQbpidfATeEEN2pw0CjhnzXqYM3xxWiINcterzPaTOFZAUKra4U0QwCaWJcRT
	 NEf515e9SRVNg==
Subject: Re: [PATCH net-next v2 03/10] net: microchip: vcap: index rule ids
 with an xarray
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 18:09:31 +0000
Message-ID: <179727177191.3136.526922355681252103@kernel.org>
In-Reply-To: <20261210-sparx5-l3-fib-tracking-v2-3-a267d9b3606a@microchip.com>
References: <20261210-sparx5-l3-fib-tracking-v2-3-a267d9b3606a@microchip.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The kunit test vcap_api_rule_id_test
  (drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c) is meant to…

--

net: microchip: vcap: index rule ids with an xarray

This commit replaces the list-walking rule id allocation and lookup in
the VCAP API with an xarray in struct vcap_control. vcap_alloc_rule()
reserves the id as a tagged pointer, vcap_insert_rule() stores the
installed copy in the slot, and vcap_free_rule() releases the slot with
xa_cmpxchg(). A kunit test of the id lifecycle is added.

> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
> index 675289001a001..4e833577ddee7 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c

[ ... ]

> @@ -1690,6 +1691,64 @@ static void vcap_api_rule_insert_reverse_order_test(struct kunit *test)
>  	vcap_del_rule(&test_vctrl, &test_netdev, 200);
>  }
>  
> +static void vcap_api_rule_id_test(struct kunit *test)
> +{

[ ... ]

> +	rule = vcap_alloc_rule(&test_vctrl, &test_netdev, 10000, VCAP_USER_QOS,
> +			       10, 100);
> +	KUNIT_ASSERT_FALSE(test, IS_ERR(rule));
> +	vcap_free_rule(rule);
> +	KUNIT_EXPECT_NULL(test, vcap_rule_load(&test_vctrl, 100));

[Severity: Low]
Can this expectation ever fail? vcap_rule_load() returns NULL for an
empty slot. It also returns NULL for a slot that still holds the tagged
reservation:

drivers/net/ethernet/microchip/vcap/vcap_api.c:vcap_rule_load() {
	void *entry = xa_load(&vctrl->rules, id);

	if (xa_pointer_tag(entry) == VCAP_RULE_RESERVED)
		return NULL;
	return entry;
}

So this check seems to pass whether or not the xa_cmpxchg() in
vcap_free_rule() released id 100.

> +
> +	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 10, 100, 12,
> +				  3060);

This call is the next point where an unreleased id would show up. In
that case vcap_alloc_rule() returns ERR_PTR(-EEXIST), but
test_vcap_xn_rule_creator() only checks:

	KUNIT_EXPECT_PTR_NE(test, NULL, rule);

An ERR_PTR passes that check. The pointer is then passed to
vcap_set_rule_set_keyset() and the other helpers, and they dereference
it.

Wouldn't a regression in the release path then oops the kunit run
instead of showing up as a test failure?

Would checking the raw slot make this check effective? For example:

	KUNIT_EXPECT_NULL(test, xa_load(&test_vctrl.rules, 100));

A check for the reserved tag right after vcap_alloc_rule() could also
cover the reservation step.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a%40microchip.com

