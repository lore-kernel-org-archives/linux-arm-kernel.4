Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA43606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HY9+TE7R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z47LqInX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vLoH3L8ZybzAZ+g42Hve9BqExy7kL1chUn4B7KkVKHw=; b=HY9+TE7R3MbEULclB+KJbBOHIq
	7jy3FILZ/DzntnTVOVH2Vf+BWMluDqKRD9GJUudxUZ66iigIeo8L7RelxagxT1OaSAfKRw1dqZvr0
	+7dcM1WHeUeHEpXSKlINXdOtSeMqVjR7bEu9nVSqc99KKSEEvYLFKHhROj5iyrYEHJ7e5tzif2HRb
	pfzfYoP/HhLBCI+0udzPfRM28B8vDLDWrw2DGHnZOh/EFcIvsdzcl5sdDaN4m7c/ndFMqyQhGOZYg
	OZZDsggKgaVzFJq2PT0WzqRvWZEvCJqAahRYgVzGRRigvKrTWmtGnNpowqfu1Wp8mejMEWJK+QjaS
	TQZqbN+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUps-0000000DnDA-1xSE;
	Thu, 10 Dec 2026 03:28:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUpl-0000000DnAW-1ajO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:28:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CC79660DF7;
	Thu, 10 Dec 2026 03:28:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4331F0092B;
	Thu, 10 Dec 2026 03:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873320;
	bh=vLoH3L8ZybzAZ+g42Hve9BqExy7kL1chUn4B7KkVKHw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z47LqInXBQj7dxoZ2v60dJxpEcsKIuBeHLidEebnEsZZJCrk85mYh8OXlhKpKcHqH
	 yWh3DdRJRuTGOx2YUNZ8dRXYxdQuAn0/sHmv641Gst7XUpfvx0VRzPBucY86/eslO/
	 QFeGZksWXFuFej8wmLimrHE8HiPunW8UhkruWwy/jngaWT57a3CtbuyiVNCP5WAT/q
	 HS8w+cNV5nzyyY7SwLCpF2ZNnFfKKTrT2lOy4opm+DwC0vB4bR2FaY727zY6nh/+pU
	 QRZSxNwy9h0Y+p88qPWhtoyUnjepqOXRR4RMyiN/QHPX6TSHikpzGNxTyCUAus3+Kl
	 u0S7t0jHRpIkQ==
Subject: Re: [PATCH net-next 4/9] net: microchip: vcap: make vcap actionset
 decoding type_id aware
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 03:28:39 +0000
Message-ID: <179687331935.3148.12027237601657946299@kernel.org>
In-Reply-To: <20261207-sparx5-l3-fib-tracking-v1-4-bb83dbbff918@microchip.com>
References: <20261207-sparx5-l3-fib-tracking-v1-4-bb83dbbff918@microchip.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Since this patch, reading a rule back depends on the TYPE action
  field being present in the encoded action stream.

--

net: microchip: vcap: make vcap actionset decoding type_id aware

This commit changes vcap_verify_actionstream_actionset() so that it
decodes the TYPE action field from the action stream and compares it
with the actionset type_id. Before, it only matched on subword length.
This is needed for LPM, where the ARP_PTR and ARP_ENTRY actionsets
share a subword length and differ only by type_id.

> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
> index 6563bd7187ab5..7d512291df8cc 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c

[ ... ]

> @@ -1365,8 +1366,12 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
>  	if (!fields)
>  		return false;
>  
> -	/* Later this will be expanded with a check of the type id */
> -	return true;
> +	typefld = &fields[VCAP_AF_TYPE];
> +	vcap_iter_init(&iter, vctrl->vcaps[vt].act_width, tgt,
> +		       typefld->offset);
> +	vcap_decode_field(actionstream, &iter, typefld->width, &value);
> +
> +	return value == info->type_id;
>  }

[Severity: Low]
The commit message says:

  Encoding always writes the TYPE field of an actionset, in
  vcap_add_type_actionfield(), so a rule read back carries the type_id it
  was written with.

Does the code actually guarantee this? vcap_val_rule() ignores the return
value of vcap_add_type_actionfield():

drivers/net/ethernet/microchip/vcap/vcap_api.c:vcap_val_rule() {
    ...
	vcap_add_type_keyfield(rule);
	vcap_add_type_actionfield(rule);
	/* Add default fields to this rule */
	ri->vctrl->ops->add_default_fields(ri->ndev, ri->admin, rule);
    ...
	return vcap_rule_space(ri->admin, ri->size);
}

vcap_add_type_actionfield() calls vcap_rule_add_action_u32() or
vcap_rule_add_action_bit(). Both end in vcap_rule_add_action(), which
returns -ENOMEM if kzalloc_obj() fails. In that case the TYPE action is
never added. vcap_val_rule() still returns success, and the rule gets
encoded with the TYPE bits left at 0.

With the strict comparison above, could such a rule fail to read back?
Take a sparx5/lan969x IS0 CLASSIFICATION or CLASS_REDUCED rule (type_id
1). No actionset would match in vcap_find_actionstream_actionset(), so
vcap_decode_actionset() would print "could not find valid actionset" and
return -EINVAL.

That would make vcap_get_rule() and the debugfs dump fail. It would also
affect vcap_disable_rule():

	err = vcap_decode_actionset(ri);
	if (err)
		return err;

	ri->state = VCAP_RS_DISABLED;
	ri->vctrl->ops->init(ri->ndev, ri->admin, ri->addr, ri->size);

Here the rule would never be marked disabled or erased. Also,
vcap_disable_rules() stops iterating on the error, so the rule would stay
active in hardware.

Before this patch the check always returned true, so these rules still
decoded. The ignored return value already existed, but this patch now
depends on it.

This needs a small GFP_KERNEL allocation to fail, for example under fault
injection. Should vcap_val_rule() return the vcap_add_type_actionfield()
error instead? Otherwise, the claim in the commit message could be
weakened.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918%40microchip.com

