Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89201606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kKfUzS34;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FD/pJvVW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=grjnw5puPE7l6wtsnF5LhOYtUkCM8JT1M9xJZAAwKu8=; b=kKfUzS34M0hXmJ3T08A1bQC9//
	w7mQoT5S6g1I9I+mnEjRSkmy9+2QRiNYi/5RtIun4y/AMVNOt0f0CL5rRPEZkeJTu35VYI/neT+3o
	fQxGIyao7NsIDhiJPx/2CPWA0t1n0M4Chu8DDHstYrFCRlx+oaZbC/xFfwPjRHXzdo7OY0z4a2PLt
	MkDwbsvZ/4EpXHqc6vqK7r9Sg05lxEtlSiPB0kJavoX3WNNNTH1798wtkPm37VPNTzl2AF5S8gGWi
	k4O1Bpgj7miYkDUrZY8MKzl/k73oyKGmkP32adu7V7WjR0sSpRs1QM3cN52fAqmCDlb/uzCbtp5S5
	r2DIdZIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlr4-0000000DIOr-2twV;
	Wed, 16 Dec 2026 10:03:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlqy-0000000DIM4-1hqH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:03:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9A8984309C;
	Wed, 16 Dec 2026 10:03:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5F531F00936;
	Wed, 16 Dec 2026 10:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415398;
	bh=grjnw5puPE7l6wtsnF5LhOYtUkCM8JT1M9xJZAAwKu8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FD/pJvVWL8KCxeuhDRqRc6aaW8vZf0KCOAQjMChex5pgb2rV6HqOAjSwBNqMsXmse
	 X2xkSSQtPz7eUoRViBuWZ6fn5E8r1tWUNzFydsxkkDRykxGdYWSVTiLih4wnp90ixo
	 exhdyT5z/52OZ5e3Xg+e3eRsCPcWikRzTsD/Ch/fRszvtYh97AV2E7TTdmSxwpzqTr
	 76ftNqzK/S8KegZJlWpVIt+7mON+fHKeSeylwMxRZ23F8O55DrQCkwY9N2NqQv19Hq
	 cOqU0xjtWYAyctVQJ9oQ7QxrHsmuy0Ld2safL+uFPjuzzlT6awSIFepp+LH0A/0I/P
	 exdXatZw9cWvA==
Subject: Re: [PATCH net-next v3 05/10] net: microchip: vcap: make vcap
 actionset decoding type_id aware
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 10:03:17 +0000
Message-ID: <179741539735.3136.8460345782309087330@kernel.org>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-5-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-5-5f6325333bea@microchip.com>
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

- [Low] The patch adds a type_id check to
  vcap_verify_actionstream_actionset() in…

--

net: microchip: vcap: make vcap actionset decoding type_id aware

This commit adds a type_id check to vcap_verify_actionstream_actionset(),
so that reading a rule back can tell apart actionsets that have the same
subword length but different type_id values. The TYPE field is decoded
from the action stream at the offset from the actionset model and compared
with the type_id of the actionset.

> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
> index 0df468d1223b5..a72d787ae3c88 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c

[ ... ]

> @@ -1358,8 +1359,12 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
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
This isn't a bug, but does any KUnit test reach this new decode and
compare code?

As far as I can see, every KUnit path that reads a rule back uses an
actionset with type_id -1. Those calls return early here, before the new
code runs:

	/* a type_id of value -1 means that there is no type field */
	if (info->type_id == (u8)-1)
		return true;

The paths I found:

  vcap_api_rule_id_test() in vcap_api_kunit.c is the only caller of
  vcap_get_rule(). It creates its rule with test_vcap_xn_rule_creator()
  using size 12. That maps to VCAP_AFS_FULL, and FULL has
  .type_id = -1 in vcap_model_kunit.c.

  vcap_api_show_admin_test() in vcap_api_debugfs_kunit.c goes through
  vcap_show_admin()->vcap_decode_rule() on an IS2 VCAP_AFS_BASE_TYPE
  rule. BASE_TYPE also has type_id -1.

  vcap_enable_lookups(..., false) in vcap_api_kunit.c ends up in
  vcap_disable_rule()->vcap_decode_actionset(), also on an IS2 BASE_TYPE
  rule.

The KUnit IS0 model already defines VCAP_AFS_CLASSIFICATION (type_id 1,
2 subwords) and VCAP_AFS_CLASS_REDUCED (type_id 1, 1 subword).
test_vcap_xn_rule_creator() already writes rules with them for sizes 2,
3 and 6, but no test reads those rules back.

That means a wrong offset, a wrong width or a bad comparison here would
still pass every KUnit test. The commit message says the check also
applies to IS0 CLASSIFICATION and CLASS_REDUCED on sparx5 and lan969x,
and to IS1 S1 on lan966x. A regression in those actionsets would only
show up on real hardware.

None of the later patches in the series seem to touch
vcap_api_kunit.c, vcap_api_debugfs_kunit.c or vcap_model_kunit.c.

Could a test be added that reads back a CLASS_REDUCED or CLASSIFICATION
rule with vcap_get_rule()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea%40microchip.com

