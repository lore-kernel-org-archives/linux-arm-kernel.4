Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4384F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2XAUmLTq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Och6IntR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OMgGzxYefQNu0FAEUoW92P8dc4PA2p8nnMFLQu/e73U=; b=2XAUmLTqCwKeS+lWpGgE0lfMNu
	Al7Cqj7Y900OxIlkhP57/VxjhWOriq0trytlVkaoCXFZEDz9cI6abOgxVKYgxVE74k3DB3gCiPN2J
	Nfz9f0+c5r4z2lFReqSOw5EoMDpzYc2oXCQUgvycpUQo+2cWYOUZ1uMHbNIsmBUNVdfb2uFDAUzb2
	qdtrYCeBNLLQB6vMl7bgvv4zDxlHlp3deHvpSE1AYrl0HMBfs+eLwiWOEECWsMP+R/LTaN8c6inoo
	piDq92WFWJyEL0e4tvTxnrL3YWf1ErOSmMiG7UyIpdmcLPgvV1pCiMiapwqzqB8M5I5dUIwXKx5Tr
	2EXWZ55g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUps-0000000DnDl-3TBt;
	Thu, 10 Dec 2026 03:28:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUpo-0000000DnBq-2rwx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:28:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7B6AF60DBB;
	Thu, 10 Dec 2026 03:28:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8948C1F00A18;
	Thu, 10 Dec 2026 03:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873323;
	bh=OMgGzxYefQNu0FAEUoW92P8dc4PA2p8nnMFLQu/e73U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Och6IntRhyvzWuhcLOyb5T69QFQ8W846D5auSQNtyIfhgMshDEhwntyuy1SJGyHr3
	 iQp1pWhcyW28tDdtGK1aR94zebCk5EnF/0I0viNipoQeS6w3r9ReRZEXgJ3eJ7CTze
	 vqbWr9TKoZlEUJSHVh0IVcBUH9MZ9XTRII4G6h5lGl7BcDEoCm0UOn40LZjKOp2VQw
	 KwJSy3tUF9HgFYAvRKQ8TwKcuO1VdrwEFgIxPF5D5A0vUnfItkx0HPuEo3Rb4Ldz2H
	 wGQsYp4xmaQYBG4sxvUq+fhgYjxaaHZ88qL3q1mFd1F551hs0Jk+7zL+SdxYBnl1yJ
	 xq2m5PGBy3SdA==
Subject: Re: [PATCH net-next 8/9] net: sparx5: trap tracked FIB entries to the CPU
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 03:28:42 +0000
Message-ID: <179687332209.3148.4086333157468116724@kernel.org>
In-Reply-To: <20261207-sparx5-l3-fib-tracking-v1-8-bb83dbbff918@microchip.com>
References: <20261207-sparx5-l3-fib-tracking-v1-8-bb83dbbff918@microchip.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch adds the first sparx5 VCAP user that runs without
  RTNL, and its rules can end up with the same auto-generated rule id as…
- [Medium] net: sparx5: O(N^3) VCAP rule ID allocation when offloading
  FIB routes
- [Low] net: sparx5: redundant sparx5_rr_fib_flush() in
  sparx5_rr_router_init()

--

net: sparx5: trap tracked FIB entries to the CPU

This commit programs an LPM VCAP rule with an all-zero MAC ARP action for
every tracked FIB entry, so the chip redirects matching traffic to the CPU.
It also installs a fe80::/10 link-local trap rule at router init, before
the FIB notifier is registered.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> index 2c065e21767db..0e789d85b8022 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c

[ ... ]

> @@ -423,11 +545,110 @@ sparx5_rr_fib_entry_create(struct sparx5 *sparx5, struct sparx5_rr_fib_key *key,
>  	return ERR_PTR(err);
>  }
>  
> +static int
> +sparx5_rr_lpm_arp_entry_create(struct sparx5 *sparx5,
> +			       struct sparx5_iaddr *addr,
> +			       u32 prefix_len, unsigned char mac[ETH_ALEN],
> +			       u16 evmid, struct sparx5_rr_hw_route *hw_route)
> +{
> +	struct net_device *pdev = sparx5->router->port_dev;
> +	struct vcap_control *vctrl = sparx5->vcap_ctrl;
> +	u32 priority = sparx5_rr_lpm_prio(prefix_len);
> +	struct vcap_rule *rule;
> +	u32 mac_msb, mac_lsb;
> +	int err;
> +
> +	sparx5_rr_split_mac(mac, 32, &mac_msb, &mac_lsb);
> +
> +	rule = vcap_alloc_rule(vctrl, pdev, VCAP_CID_PREROUTING_L0,
> +			       VCAP_USER_L3, priority, 0);

[Severity: Medium]
Does this scale to a full routing table?

Every tracked route now calls vcap_alloc_rule() with id 0, so the id
comes from vcap_set_rule_id(). That probes next_id = 1, 2, 3, ... from
the start on every call. Each probe is a vcap_rule_exists() walk over
the rules list of every VCAP instance. With k - 1 LPM rules already
holding ids 1 to k - 1, the k-th route costs about k^2 / 2 list
visits, so installing N routes is O(N^3).

The LPM VCAP on SparX-5 and LAN969x has room for about 3060 IPv4 or
about 1020 IPv6 rules. Filling it means on the order of 1.7e8 list
visits for IPv6 and several billion for IPv4.

All of that runs in sparx5_rr_fib4_event_work() and
sparx5_rr_fib6_event_work() with sparx5->router->lock held. The id
search itself runs under the VCAP lock taken in vcap_alloc_rule(). The
initial FIB dump done by register_fib_notifier() would hit this as
soon as the router comes up on a box with a large table.

While that runs:

- the ordered sparx5_router_owq makes no progress,
- TC flower offload waits on the VCAP lock,
- anything that takes router->lock under RTNL, such as the netdevice
  and inetaddr notifiers, blocks with RTNL held.

TC flower rules added with id 0 afterwards also pay an O(N^2) id scan
across all of the installed LPM rules.

Would it make sense for the router to hand out its own ids, from an
IDA or a reserved range, and pass them to vcap_alloc_rule()
explicitly? Each allocation would then be a single vcap_rule_exists()
walk. Depending on how the range is chosen, it could also help with
the duplicate id race against sparx5_tc_flower_replace(). Or should
vcap_set_rule_id() itself stop rescanning from 1 on every call?

[Severity: Medium]

Can this LPM rule get the same auto-generated VCAP rule id as a TC flower
rule?

This function runs from the router's ordered workqueue, which holds only
sparx5->router->lock and not RTNL:

sparx5_rr_fib4_event_work() / sparx5_rr_fib6_event_work()
  sparx5_rr_fib_replace()
    sparx5_rr_fib_entry_hw_apply()
      sparx5_rr_lpm_arp_entry_create()
        vcap_alloc_rule(..., VCAP_USER_L3, priority, 0)

The fe80::/10 rule also comes through here, from sparx5_rr_router_init().
mchp_sparx5_probe() calls that after sparx5_register_netdevs(), so TC
offload can already be running at that point.

vcap_alloc_rule() chooses the id under vctrl->lock in vcap_set_rule_id(). It
takes the lowest id that vcap_rule_exists() does not find. The lock is
then dropped, and the rule is not on any admin->rules list yet.

This function then sleeps in the GFP_KERNEL key and action allocations
before vcap_val_add_rule() inserts the rule. vcap_add_rule() does not check
for a duplicate id:

vcap_add_rule() {
    ...
	vcap_lock(ri->admin);

	vcap_rule_set_state(ri);
	ret = vcap_insert_rule(ri, &move);
    ...
}

sparx5_tc_flower_replace() runs under RTNL and also asks for an
auto-generated id:

	vrule = vcap_alloc_rule(vctrl, ndev, fco->common.chain_index, VCAP_USER_TC,
				fco->common.prio, 0);

If that runs on another CPU inside this window, would both rules be
inserted with the same id?

Deletes by id go through vcap_get_locked_rule(), which returns the first
match in vctrl->list order:

	list_for_each_entry(admin, &vctrl->list, list) {
		vcap_lock(admin);
		list_for_each_entry(ri, &admin->rules, list)
			if (ri->data.id == id)
				return ri;

If two rules share an id, sparx5_rr_lpm_rule_del() could remove the TC
IS0/IS2 rule and leave the LPM trap orphaned in hardware. In the other
direction, a TC filter delete could remove the router's LPM rule. The TC
ACL rule would then stay active in hardware after TC has dropped it.

Before this patch, every sparx5 caller of vcap_alloc_rule() and
vcap_add_rule() was TC under RTNL. That makes this the first caller that
is not serialized with them. The last patch in the series ("net: sparx5:
report the offload state of trapped routes") does not seem to change this.
The router VCAP calls there still run without RTNL and without explicit
ids.

> +	if (IS_ERR(rule))
> +		return PTR_ERR(rule);
> +
> +	err = sparx5_rr_lpm_rule_xip_add(rule, addr, prefix_len);
> +	if (err)
> +		goto out;

[ ... ]

> +	err = vcap_val_add_rule(rule, sparx5_rr_lpm_proto(addr));
> +	if (!err) {
> +		hw_route->vrule_id = rule->id;
> +		hw_route->vrule_id_valid = true;
> +	}
> +out:
> +	vcap_free_rule(rule);
> +
> +	return err;
> +}
> +
> +/* After the lookup vcap_del_rule() cannot fail, so the caller always
> + * drops the rule id.
> + */
> +static void sparx5_rr_lpm_rule_del(struct sparx5 *sparx5, u32 vrule_id,
> +				   const char *what)
> +{
> +	int err;
> +
> +	err = vcap_del_rule(sparx5->vcap_ctrl, sparx5->router->port_dev,
> +			    vrule_id);

[ ... ]

> @@ -1573,8 +1853,13 @@ int sparx5_rr_router_init(struct sparx5 *sparx5)
>  	unregister_inetaddr_notifier(&r->inetaddr_nb);
>  err_unreg_fib_notifier:
>  	unregister_fib_notifier(&init_net, &r->fib_nb);
> +err_link_local_destroy:
> +	flush_workqueue(r->sparx5_router_owq);
> +	sparx5_rr_fib_flush(sparx5);
> +	sparx5_rr_lpm_link_local_destroy(sparx5);
>  err_router_hw_deinit:
>  	sparx5_rr_router_hw_deinit(sparx5);
> +err_workqueue_destroy:
>  	destroy_workqueue(r->sparx5_router_owq);
>  	sparx5_rr_fib_flush(sparx5);
>  err_fib_ht_destroy:

[Severity: Low]
Is the sparx5_rr_fib_flush() left after destroy_workqueue() still
needed?

Entries only reach r->fib_list through sparx5_rr_fib_replace(), which
runs from fib work queued by sparx5_rr_fib_event() after
register_fib_notifier(). Every label at or above err_link_local_destroy
now unregisters the notifier first. It then drains
r->sparx5_router_owq and empties r->fib_list with its own
sparx5_rr_fib_flush(). The labels below it, err_router_hw_deinit and
the new err_workqueue_destroy, are only reached before the notifier is
registered, so the list is still empty there.

So the second flush cannot find an entry on any unwind path. It is
harmless, because sparx5_rr_fib_entry_destroy() does list_del() on
each entry and the second walk sees an empty list. Keeping both,
though, suggests the earlier labels could leave entries behind.

Could the old call be dropped? The unwind order would then match
sparx5_rr_router_deinit(), which flushes the fib entries before
sparx5_rr_router_hw_deinit().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918%40microchip.com

