Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8487F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QoMC8qM0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxiOLzL1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Oa/6t1CKKSexC8xzfE78dQWM1QUrLhMFgggoBQy3bbs=; b=QoMC8qM0/axxB5luUPNnmT+pV2
	TxawCn0YzLN5t84mqvsZeyfpeT+iDkXh/SpCc4yAgHXiDov+KHv1r0+wPDKB1NxmFbmIoFQd9YF2B
	DDXd9QrAeRKr1V7jFLd6HoWe1lrr97qD2L/F0jqz0ZQu0QOZiRyMv58bO/guhHdk1IkjXSiWsidzA
	WhHlKVwPUm0JQBvl+Z1Y/aJLBTkQ92DKXV1UdpmE5Qt/PTZKw59QLj+lCDSFHcrjwZvPKz/96kf6e
	NCopCw/0l0fA70JltsAvLzLiJ+2CXsAU5sZESeN5tRyK47rUudPLIpV50mwg90CqBJSvtdhu6vK7T
	bNJkNW5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAUZ-00000008SfG-1sTf;
	Mon, 14 Dec 2026 18:09:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAUR-00000008Scu-2Rm0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:09:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4F2261D0E;
	Mon, 14 Dec 2026 18:09:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC79B1F00936;
	Mon, 14 Dec 2026 18:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271774;
	bh=Oa/6t1CKKSexC8xzfE78dQWM1QUrLhMFgggoBQy3bbs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VxiOLzL12+r7QHfG92uaWjyeaBpCvAHkWElK+uMU00QHdkka2Pni/doKLWW36IVpC
	 vjuladdEYa5bd0C7Ynna9mbRcoOya13ZfPX2Y9CmJKn2X6GLFxSC2aWfXSYmecuQKZ
	 AD/pGZ1eCaJ6aXX8LkOLJ5J5wbUlW1/E9Ozqfi5YqZBOoMiMP/Qhj5j1RZvLzCiICq
	 wQvWYDbb73mcdiskT23MV+6crUApMo7fynVMz/wYQMrEC145IQ65dIDx5xeKiY2NcE
	 LXxn/cryU+6WsKw/5baHHkWdwjhq5leFThzsT62abKUD4yQQET1DZW23HG6EXnoVI5
	 Mu1AsXC76Fd5w==
Subject: Re: [PATCH net-next v2 07/10] net: sparx5: vcap: add lpm vcap implementation
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 18:09:33 +0000
Message-ID: <179727177325.3136.6065623176778547040@kernel.org>
In-Reply-To: <20261210-sparx5-l3-fib-tracking-v2-7-a267d9b3606a@microchip.com>
References: <20261210-sparx5-l3-fib-tracking-v2-7-a267d9b3606a@microchip.com>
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

- [Low] On sparx5 the patch moves Super VCAP block 9 from IS0 CLM-0
  (which drops from 2 blocks to 1, halving the address space for chains…
- [Low] The commit message does not mention the new tc-side guards.
- [Low] sparx5_vcap_validate_keyset() gains a static LPM keyset list
  through sparx5_vcap_lpm_get_port_keysets().

--

net: sparx5: vcap: add lpm vcap implementation

This commit adds an LPM VCAP instance for sparx5 and lan969x. It reuses
the Super VCAP accessors for range init, cache read/write, update, move
and block allocation. On sparx5, Super VCAP block 9 moves from IS0 CLM-0
to LPM, and on lan969x the unused block 5 is used. The tc flower and
matchall paths are also changed to reject the new LPM chain range.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_tc_flower.c b/drivers/net/ethernet/microchip/sparx5/sparx5_tc_flower.c
> index a171439535025..ad32894d17907 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_tc_flower.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_tc_flower.c

[ ... ]

> @@ -314,8 +315,10 @@ static int sparx5_tc_flower_action_check(struct vcap_control *vctrl,
>  	 */
>  	if (last_actent->id == FLOW_ACTION_GOTO) {
>  		/* Check if the destination chain is in one of the VCAPs */
> +		admin = vcap_find_admin(vctrl, last_actent->chain_index);
>  		if (!vcap_is_next_lookup(vctrl, fco->common.chain_index,
> -					 last_actent->chain_index)) {
> +					 last_actent->chain_index) ||
> +		    (admin && admin->vtype == VCAP_TYPE_LPM)) {
>  			NL_SET_ERR_MSG_MOD(fco->common.extack,
>  					   "Invalid goto chain");
>  			return -EINVAL;
> @@ -1569,7 +1572,7 @@ int sparx5_tc_flower(struct net_device *ndev, struct flow_cls_offload *fco,
>  	/* Get vcap instance from the chain id */
>  	vctrl = port->sparx5->vcap_ctrl;
>  	admin = vcap_find_admin(vctrl, fco->common.chain_index);
> -	if (!admin) {
> +	if (!admin || admin->vtype == VCAP_TYPE_LPM) {
>  		NL_SET_ERR_MSG_MOD(fco->common.extack, "Invalid chain");
>  		return err;
>  	}
> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_tc_matchall.c b/drivers/net/ethernet/microchip/sparx5/sparx5_tc_matchall.c
> index 4961b49fe1831..2d7f6f493a98b 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_tc_matchall.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_tc_matchall.c

[ ... ]

> @@ -68,6 +69,23 @@ static int sparx5_tc_matchall_replace(struct net_device *ndev,
>  	}
>  	action = &tmo->rule->action.entries[0];
>
> +	if (action->id == FLOW_ACTION_GOTO) {
> +		admin = vcap_find_admin(port->sparx5->vcap_ctrl,
> +					tmo->common.chain_index);
> +		if (admin && admin->vtype == VCAP_TYPE_LPM) {
> +			NL_SET_ERR_MSG_MOD(tmo->common.extack, "Invalid chain");
> +			return -EINVAL;
> +		}
> +
> +		admin = vcap_find_admin(port->sparx5->vcap_ctrl,
> +					action->chain_index);
> +		if (admin && admin->vtype == VCAP_TYPE_LPM) {
> +			NL_SET_ERR_MSG_MOD(tmo->common.extack,
> +					   "Unsupported goto chain");
> +			return -EOPNOTSUPP;
> +		}
> +	}
> +

[Severity: Low]
This isn't a bug, but the commit message only covers the VCAP setup and
the Super VCAP block accounting. Could it also mention these tc changes?

Once the LPM admin is registered, vcap_find_admin() and
vcap_is_next_lookup() accept chains 6000000-6099999, which they rejected
before. The new checks in sparx5_tc_flower(),
sparx5_tc_flower_action_check() and sparx5_tc_matchall_replace() keep tc
out of that range.

This also changes what users see. Before this patch, a matchall goto into
chain 6000000 failed with -ENOENT from vcap_enable():

	admin = vcap_find_admin(vctrl, dst_cid);
	if (!admin)
		return -ENOENT;

With this patch it fails with -EOPNOTSUPP from the new check above.

>  	mall_entry = kzalloc_obj(*mall_entry);
>  	if (!mall_entry)
>  		return -ENOMEM;
> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c b/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c
> index f9f2ec8e4b098..b5ea0b35ca4c8 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c
> @@ -54,8 +54,8 @@ const struct sparx5_vcap_inst sparx5_vcap_inst_cfg[] = {
>  		.lookups_per_instance = SPARX5_IS0_LOOKUPS / 3,
>  		.first_cid = SPARX5_VCAP_CID_IS0_L0,
>  		.last_cid = SPARX5_VCAP_CID_IS0_L2 - 1,
> -		.blockno = 8, /* Maps block 8-9 */
> -		.blocks = 2,
> +		.blockno = 8, /* Maps block 8 */
> +		.blocks = 1,
>  		.ingress = true,
>  	},
>  	{
> @@ -124,6 +124,18 @@ const struct sparx5_vcap_inst sparx5_vcap_inst_cfg[] = {
>  		.count = 12288, /* Addresses according to datasheet */
>  		.ingress = false,
>  	},
> +	{
> +		.vtype = VCAP_TYPE_LPM,
> +		.vinst = 0,
> +		.map_id = 6,
> +		.lookups = SPARX5_LPM_LOOKUPS,
> +		.lookups_per_instance = SPARX5_LPM_LOOKUPS,
> +		.first_cid = SPARX5_VCAP_CID_LPM_L0,
> +		.last_cid = SPARX5_VCAP_CID_LPM_MAX,
> +		.blockno = 9,
> +		.blocks = 1,
> +		.ingress = true,
> +	},
>  };

[Severity: Low]
Can anything place rules in the LPM VCAP at this commit? Both tc entry
points now reject the LPM chain range. On sparx5 this means IS0 CLM-0
gives up block 9 before the new instance has a user. Chains
1000000-1199999 drop from 6144 to 3072 addresses.

The user arrives later in the series, in "net: sparx5: trap tracked FIB
entries to the CPU". There, sparx5_rr_lpm_arp_entry_create() calls
vcap_alloc_rule() with VCAP_CID_PREROUTING_L0 and VCAP_USER_L3. The
commit message already states the capacity trade-off.

Would it help to say in the commit message that the LPM VCAP is first
populated by that later patch?

[ ... ]

> @@ -760,6 +792,9 @@ sparx5_vcap_validate_keyset(struct net_device *ndev,
>
>  	/* Get a list of currently configured keysets in the lookups */
>  	switch (admin->vtype) {
> +	case VCAP_TYPE_LPM:
> +		sparx5_vcap_lpm_get_port_keysets(&keysetlist, l3_proto);
> +		break;
>  	case VCAP_TYPE_IS0:
>  		lookup = sparx5_vcap_is0_cid_to_lookup(rule->vcap_chain_id);
>  		sparx5_vcap_is0_get_port_keysets(ndev, lookup, &keysetlist,

[Severity: Low]
This isn't a bug, but sparx5_vcap_validate_keyset() now handles the
static LPM keysets and the related helpers do not:

  sparx5_vcap_get_port_keyset() has no VCAP_TYPE_LPM case. It would hit
  sparx5_vcap_type_err() and return -EINVAL.

  sparx5_vcap_set_port_keyset() has no VCAP_TYPE_LPM case either, so it
  would also log the "not supported" error.

  sparx5_vcap_is_known_etype() falls into its default case and returns
  false for LPM.

These helpers seem to be called only from sparx5_tc_flower.c, through
sparx5_tc_flower(), and that function now rejects LPM admins. The later
consumer, sparx5_rr_lpm_arp_entry_create(), doesn't call any of them.

Could they get matching LPM cases to keep the switch statements
consistent?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a%40microchip.com

