Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87774606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pVSPTf/d;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bB0AHrzO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B1VT9WOWVfFu/FJU/BhuDtslgltxS3p0HLvc/vUngKc=; b=pVSPTf/dqiLnGDyISX86hR+Bve
	645bzgCmDVl5Liw9RAsJhylQYlQ+8m1w0431aCnVZI0gz+aBskpo/PJEIfqz3b79y5DXwyIR5/VmU
	N0dT/wf7CggXZSpdzX2KO3M78THTirNdgddCKOe5j24rL/A8FsYhdM0NSkKAKv/JCQkXsVEH6zZsx
	L/IeZCw4D2m5qiCqYFCsv0T33VcEZjwE3A7j3bFZgNz2qmrCLg7rSPbCe0vqF2p2b8art5mOO6mDO
	k1WlXaTLgDk9VMV4f2UEVDNUojQtbHen4d73ag219ovcv66YcMqvQBX5phwtJ7guQX/Q8uN02t1/4
	KCzKQ8SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlr5-0000000DIP8-1Key;
	Wed, 16 Dec 2026 10:03:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlqy-0000000DIMO-36FK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:03:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1BA96626D8;
	Wed, 16 Dec 2026 10:03:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4C71F01567;
	Wed, 16 Dec 2026 10:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415399;
	bh=B1VT9WOWVfFu/FJU/BhuDtslgltxS3p0HLvc/vUngKc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bB0AHrzO3jnUaunSEIZoLO6oYUoxUfetn9aN/BDWbI3iVsdg0wd5Zozs4k5uqBrux
	 kdvy99GOjYxSRC7XIduY1butyASlXxhbGBvgt/1spfK48NPHWP03AbudQy4aNbyGSJ
	 7+5BwB9Fuw6eTl3fFNwFH6FWmLaezDvu/UYziqGoBgpTr7QczzSlfmvixAL9X7GMgV
	 w4dI7IRili5/LO9u/XAm8aZDkLMz1t3la7OP9nubGiZPV6dgWjG8pkTiiv45WMxm/Q
	 QC5ggqcM7EoUrTozzWFbMhB5xUINB+xwE18Pa8P01p9LsGLJXtr3Yq+1mb+RRoDdca
	 r9+1N6r1t8mcA==
Subject: Re: [PATCH net-next v3 07/10] net: sparx5: vcap: add lpm vcap implementation
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 10:03:18 +0000
Message-ID: <179741539868.3136.4563821036678994377@kernel.org>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-7-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-7-5f6325333bea@microchip.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message does not mention that this patch changes TC
  flower and TC matchall offload, which userspace can see.

--

net: sparx5: vcap: add lpm vcap implementation

This adds an LPM VCAP instance for sparx5 and lan969x. It is allocated
from the Super VCAP blocks: block 9 is taken from IS0 CLM-0 on sparx5,
and the previously unused block 5 is used on lan969x. The existing Super
VCAP helpers are reused for LPM, with a static keyset selection and no
default fields.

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
This isn't a bug, but should the commit message mention these tc
changes? Userspace can see them, and the commit message doesn't
describe them.

Before this patch, no vcap_admin covered chains 6000000-6099999. tc
requests on that range were rejected only because vcap_find_admin()
returned NULL. With the new LPM admin, vcap_find_admin() and
vcap_is_next_lookup() now succeed for that range. The patch therefore
adds explicit rejections in four places:

  sparx5_tc_flower(): "Invalid chain" (-EINVAL)
  sparx5_tc_flower_action_check(): "Invalid goto chain" (-EINVAL)
  sparx5_tc_matchall_replace(): "Invalid chain" (-EINVAL) for an LPM
    source chain
  sparx5_tc_matchall_replace(): "Unsupported goto chain" (-EOPNOTSUPP)
    for an LPM goto target

The error for a matchall goto to chain 6000000 also changes. It used to
fail in vcap_enable_lookups()->vcap_enable() with -ENOENT ("Could not
enable VCAP lookups"). It now fails earlier with -EOPNOTSUPP
("Unsupported goto chain").

These checks reserve the LPM block for the L3 user. They are also the
only thing keeping tc away from helpers that don't handle LPM, such as
sparx5_vcap_get_port_keyset(), sparx5_vcap_set_port_keyset() and
sparx5_vcap_is_known_etype().

Could the commit message describe this policy and the dependency on
these checks?

>  	mall_entry = kzalloc_obj(*mall_entry);
>  	if (!mall_entry)
>  		return -ENOMEM;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea%40microchip.com

