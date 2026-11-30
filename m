Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E56606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xaJT/CIz;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SI7g2W9T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IrBXcgMtQZpwvGlGJA61YWwYw/GjYkP4DEyZJiXixRQ=; b=xaJT/CIzyU9w/+fyRgeS8+JRCU
	mZSpBYwzvSn1tTqke55XzymeANkI5OLiAIM0LlBQX/Oeqk93a8lpWj620We+4cE3kHVf7oilCbowv
	64qUC2g91hqGseBsrExCSShoPDkz//FhSCqrPPNJIpwhfNYDII09L5rjTqiIoYkEz7CC7EaTqJTup
	1MNrV4r0fnjM/ZWFgGSy1gF4NNfaanYXDoBJ5rci+T7jnSVGclzGcIWiPo7MERN7Dl/l57nUCTV5O
	SsMwqQvLc21i0fChlS3o7qDEc2i/PrCy8ooN0bMX0w8z/RQlM283tCP2VVdHeKn85OjgpU3+PGD6s
	JmOk9RVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1lv-00000004nSM-012b;
	Mon, 30 Nov 2026 13:50:23 +0000
Received: from mgamail.intel.com ([198.175.65.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1lg-00000004nOz-3J1F;
	Mon, 30 Nov 2026 13:50:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796046609; x=1827582609;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IrBXcgMtQZpwvGlGJA61YWwYw/GjYkP4DEyZJiXixRQ=;
  b=SI7g2W9Tt5Y4BD0BC7amIoLTFVqvy1uUQQcoY92LQ4vW147qQSTL/wp3
   2OlwAgOsuPOQcFSkHfTEq3FbfEWbToJIeBRdbnDwf9BSxyW0iOL72iDFI
   CA11eig3yDpaxJv1EMKtkLeRbVuZJCZIO1yTz/qYvviCB+twS0xukUHKG
   gKg/7/E7ACRocpO2pOjz91JXm+mvBKXZtG8BSriJAhRsZpgTE2IwOXDeM
   huHg919Ebj1vY2KsNFmL0rfFKtcRpCEWPNP5a1dXgpImRaeij0HopgVDl
   gQN+K6tJyJmQ/Diqdl9QpjeMuCSWpPoHxRwsYazfDhtfz9oM5u48svtXU
   w==;
X-CSE-ConnectionGUID: 59wDMIz3Sn+iZroGd237hQ==
X-CSE-MsgGUID: eKsJRGMnTLCcu5wBYV21PQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4865313"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4865313"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:50:08 -0800
X-CSE-ConnectionGUID: vnDSKvkuT5eOl/hLgVJ4sg==
X-CSE-MsgGUID: jbLTForzScGjgTeNDWvzmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12793757"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 30 Nov 2026 05:50:06 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id EB87D99; Mon, 30 Nov 2026 14:50:04 +0100 (CET)
Date: Mon, 30 Nov 2026 14:50:04 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: aiyengar1990@gmail.com
Cc: Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Heiko Stuebner <heiko@sntech.de>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] usb: typec: fusb302: Toggle with the default Rp
 current
Message-ID: <aw1_DMDVso5FPSdd@black.igk.intel.com>
References: <20261126-tcpm-attach-reboot-v3-0-1c97dfa5024a@gmail.com>
 <20261126-tcpm-attach-reboot-v3-2-1c97dfa5024a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-tcpm-attach-reboot-v3-2-1c97dfa5024a@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_055008_864227_DC047B9A 
X-CRM114-Status: GOOD (  20.39  )
X-Spam-Score: -4.2 (----)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 09:19:22AM +0000, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> The FUSB302 does not detect some sinks while toggling with Rp 3.0A.
> Toggle with the default current and set the requested one on attach.
> 
> Fixes: c034a43e72dd ("staging: typec: Fairchild FUSB302 Type-c chip driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/tcpm/fusb302.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/fusb302.c b/drivers/usb/typec/tcpm/fusb302.c
> index 83bd287dadc7..64d02cc0ecae 100644
> --- a/drivers/usb/typec/tcpm/fusb302.c
> +++ b/drivers/usb/typec/tcpm/fusb302.c
> @@ -97,6 +97,7 @@ struct fusb302_chip {
>  	/* chip status */
>  	enum toggling_mode toggling_mode;
>  	enum src_current_status src_current_status;
> +	enum src_current_status toggling_src_current;
>  	bool intr_togdone;
>  	bool intr_bc_lvl;
>  	bool intr_comp_chng;
> @@ -942,10 +943,11 @@ static int tcpm_start_toggling(struct tcpc_dev *dev,
>  	}
>  
>  	mutex_lock(&chip->lock);
> -	ret = fusb302_set_src_current(chip, cc_src_current[cc]);
> +	chip->toggling_src_current = cc_src_current[cc];
> +	ret = fusb302_set_src_current(chip, SRC_CURRENT_DEFAULT);
>  	if (ret < 0) {
>  		fusb302_log(chip, "unable to set src current %s, ret=%d",
> -			    typec_cc_status_name[cc], ret);
> +			    typec_cc_status_name[TYPEC_CC_RP_DEF], ret);
>  		goto done;
>  	}
>  	ret = fusb302_set_toggling(chip, mode);
> @@ -1357,6 +1359,12 @@ static int fusb302_handle_togdone_src(struct fusb302_chip *chip,
>  			    typec_cc_status_name[cc2]);
>  		return fusb302_set_toggling(chip, toggling_mode);
>  	}
> +	ret = fusb302_set_src_current(chip, chip->toggling_src_current);
> +	if (ret < 0) {
> +		fusb302_log(chip, "cannot set src current, ret=%d", ret);
> +		return ret;
> +	}
> +	rd_mda = rd_mda_value[chip->src_current_status];
>  	/* set polarity and pull_up, pull_down */
>  	ret = fusb302_set_cc_polarity_and_pull(chip, cc_polarity, true, false);
>  	if (ret < 0) {
> 
> -- 
> 2.55.0
> 
> 

-- 
heikki

