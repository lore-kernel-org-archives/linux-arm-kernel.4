Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91ADB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hdvZ20bb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiyf67Ew
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cayvcGyUmnhjaWFafHrl4V8wELXC5ILNbk4Qb8P84k8=; b=hdvZ20bbkZlX094Z3rP0SVJsUA
	bUB/M6FZvOXFzXIyWnwuMbyTNBN4AocaPAAHcN3hqctmHEQIei5pX7gnUsWgJRCyTaTiFMgnR+bEZ
	KrSgARdVOPiRpgVVu8Ti1D/WXQfpHENDkcK10wjyDXfZdToSi8Uo6HRofDD0AUzeSn2xLtgisyV1X
	P/iLlGM+JWvgbdsThbq9YqCGtlpzel/xHKtAASRbCxHPXfSetEvc5RxxREYK6rDKkN1tq9DcKmGaW
	54/7272pITEkEP8mKZyPUL1p4ZDl/VCZNeJSiUwu6AIVTStshamishRBXC/2ce+bxUmUoNiaSUKkH
	/UZvrR/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlqx-0000000DILt-2JhJ;
	Wed, 16 Dec 2026 10:03:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlqw-0000000DILK-1efn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:03:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 733B3626C7;
	Wed, 16 Dec 2026 10:03:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628571F00936;
	Wed, 16 Dec 2026 10:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415397;
	bh=cayvcGyUmnhjaWFafHrl4V8wELXC5ILNbk4Qb8P84k8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hiyf67EwfYaQ/KmAJdd7YnyEN60tbw7g600PSPtNZXDR9sfUkTPYXFOxuMj886sOD
	 0toDQYACDtokkRgiCxXz5JN9QQ2Z8oWW82i0Tjr52wMJP4zzWSMHfUpXtXI22NF9+n
	 uPJfihYFO6wfc8X49p6YzZ2uZCrFkTzsdazQtTla+7Q+4Ztd+YcdH61njZXVSMRvAX
	 n+mcnKbXJ8prZO7c1ykWohX1wKpKDNtUkecxAQuABCAe8LS6jyq/LmM3/arIKe9Ziv
	 Cg+bJW5wIRIrmTIBr4mv2PRd/dq6NtiDxxgEhBApMpfkDx9LoChZibGS8bLRr7QmMF
	 fiqfrzahJv4oA==
Subject: Re: [PATCH net-next v3 01/10] net: microchip: vcap: fix rule move for
 rules of coprime size
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 10:03:15 +0000
Message-ID: <179741539588.3136.15469012997551698835@kernel.org>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-1-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-1-5f6325333bea@microchip.com>
X-sashiko-severity: Medium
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In drivers/net/ethernet/microchip/vcap/vcap_api.c,
  vcap_fill_rule_gap() / vcap_del_rule() no longer clear, in software,…
- [Low] In drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c, the
  patch seeds vcap_api_rule_insert_reverse_order_test with a fixed X12…

Pre-existing issues:
- [Low] Inconsistent value of last_used_addr for an empty VCAP.

--

net: microchip: vcap: fix rule move for rules of coprime size

This commit reworks vcap_insert_rule() and vcap_fill_rule_gap() so that
all rules below an insertion or deletion point move as one block. The
offset is a multiple of the LCM of the rule sizes in that block. On
delete, the removed rule's addresses are now initialized before the move,
instead of clearing the vacated range afterwards. Inserts also get
-ENOSPC checks under the vcap lock.

> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
> index 0f8d98f2094d0..4fed72509422a 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c

[ ... ]

> @@ -2501,59 +2558,51 @@ int vcap_mod_rule(struct vcap_rule *rule)

[ ... ]

>  /* Rules needs to be moved to fill the gap of the deleted rule */
>  static int vcap_fill_rule_gap(struct vcap_rule_internal *ri)
>  {

[ ... ]

> -	/* Update the move info */
> -	move.addr = admin->last_used_addr;
> -	move.count = ri->addr - admin->last_used_addr - gap;
> -	move.offset = -(ri->size + gap + offset);
> +	/* Initialize space used by ri, as it may not be overwritten by move */
> +	ri->vctrl->ops->init(ndev, admin, ri->addr, ri->size);
>  
> -	/* Do the actual move operation */
> +	/* Apply move to HW. Move operations disable the rules they move, as
> +	 * VCAP_UPDATE_CTRL documents, so the vacated positions need no init.
> +	 */
>  	vcap_move_rules(ri, &move);

[Severity: Medium]
Can the hardware move leave stale copies of the moved rules, still valid,
at the vacated source addresses?

Before this patch, vcap_del_rule() called ops->init() on the bottom of the
old block after the move:

	vctrl->ops->init(ndev, admin, admin->last_used_addr, ri->size + gap);

The new init covers only the deleted rule's own range, and the move
usually overwrites that range right afterwards.

In vcap_api_rule_remove_in_middle_test, deleting the X6 at 774 now inits
774..779. The X3/X2 block at 768..773 is then moved up by 6 into 774..779,
and 768..773 is never cleared.

Correctness now depends on the move clearing its source. Looking at
sparx5_vcap_move() and lan966x_vcap_move(), they only program MV_CFG and
UPDATE_CTRL, with the entry, action and counter disable bits left at 0:

	lan_wr(VCAP_UPDATE_CTRL_UPDATE_CMD_SET(cmd) |
	       VCAP_UPDATE_CTRL_UPDATE_ENTRY_DIS_SET(0) |
	       VCAP_UPDATE_CTRL_UPDATE_ACTION_DIS_SET(0) |
	       VCAP_UPDATE_CTRL_UPDATE_CNT_DIS_SET(0) |
	...

The register headers in the tree also don't describe the move semantics.

The insert path relies on the same assumption in two places. One is when
vcap_move_from_block() returns a negative offset and the block moves up
into a gap. The other is the padding left by roundup().

move.offset is a multiple of the block LCM. So any source entries left
behind would be complete, aligned copies of the lowest rules, sitting
below admin->last_used_addr. They would keep matching traffic after
software has deleted the rule, until a later append overwrites them.

Is the VCAP_UPDATE_CTRL behaviour confirmed for every instance that uses
this code? That would be sparx5 IS0/IS2/ES0/ES2, lan966x IS1/IS2/ES0 and
the upcoming LPM. If not, would it be safer to keep initializing the
vacated range after the move?

>  
> -	return gap + offset;
> +	if (block_last)
> +		return block_last->addr;
> +
> +	return addr;
>  }

[ ... ]

> @@ -2566,23 +2615,12 @@ int vcap_del_rule(struct vcap_control *vctrl, struct net_device *ndev, u32 id)
>  
>  	admin = ri->admin;
>  
> -	if (ri->addr > admin->last_used_addr)
> -		gap = vcap_fill_rule_gap(ri);
> +	admin->last_used_addr = vcap_fill_rule_gap(ri);
>  
>  	/* Delete the rule from the list of rules and the cache */
>  	list_del(&ri->list);
> -	vctrl->ops->init(ndev, admin, admin->last_used_addr, ri->size + gap);
>  	vcap_free_rule(&ri->data);
>  
> -	/* Update the last used address, set to default when no rules */
> -	if (list_empty(&admin->rules)) {
> -		admin->last_used_addr = admin->last_valid_addr + 1;
> -	} else {
> -		elem = list_last_entry(&admin->rules, struct vcap_rule_internal,
> -				       list);
> -		admin->last_used_addr = elem->addr;
> -	}
> -

[Severity: Low]
This isn't a bug introduced by this patch. The removed code above and the
new vcap_fill_rule_gap() both use last_valid_addr + 1 for an empty VCAP,
but vcap_del_rules() still does:

	admin->last_used_addr = admin->last_valid_addr;

After vcap_del_rules(), the next append through vcap_next_rule_addr()
lands one aligned slot lower than it should. For example, with
last_valid_addr at 3071 an X12 rule goes to 3048 instead of 3060, and on
ES0 (size 1) the top entry stays unused.

Should vcap_del_rules() also use last_valid_addr + 1, to match the driver
init code and the kunit expectation of 3072?

>  	vcap_unlock(admin);
>  	return err;
>  }
> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
> index 83de384d3e3bd..675289001a001 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c

[ ... ]

> @@ -1622,40 +1635,54 @@ static void vcap_api_rule_insert_reverse_order_test(struct kunit *test)

[ ... ]

> +	/* Existing X12 rule at last_used_addr */
> +	struct vcap_rule_internal ri0 = {
> +		.data = {
> +			.id = 2001,
> +		},
> +		.addr = 804,
> +		.size = 12,
> +		.sort_key = vcap_sort_key(12, 12, 0, 0),

[ ... ]

>  	vcap_test_api_init(&admin);
> +	list_add_tail(&ri0.list, &admin.rules);

[Severity: Low]
With ri0 at the head of admin.rules, every insert in this test is now a
middle insert. Before this patch, this was the only kunit test that
inserted a rule before the existing first rule. The other tests that call
vcap_add_rule() only append.

Does this leave the new paths in vcap_insert_rule() without test coverage?
No test reaches the front insert placement:

	addr = admin->last_valid_addr + 1;
	if (!list_is_first(&block_first->list, &admin->rules))
		addr = list_prev_entry(block_first, list)->addr;

No test reaches the negative offset (move up) branch of
vcap_move_from_block() either. The same goes for both new -ENOSPC
returns: the vcap_rule_space() check on append, and the rollback when
block_last->addr - move->offset < first_valid_addr.

With the old setup, the X3 insert in this test would now land at 3069 and
move the X2 block up by 2268 (from 798 to 3066). No test checks that.

Also, test_cache_move() only records addr, offset and count and never
applies the move:

	test_move_addr = addr;
	test_move_offset = offset;
	test_move_count = count;

So no test asserts addr % size == 0, or that the software addresses match
the old addresses minus the hardware offset. Those are the two properties
this patch fixes.

Would it be worth keeping a front insert case and adding checks like
these?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea%40microchip.com

