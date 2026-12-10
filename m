Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7175B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SQlCVxwM;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SLxOir/g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jBUgSI3holcHkGvuA0LgNNvqqNxynqC287aYInVvxHE=; b=SQlCVxwMbIEvGhK8B/pbhfxmW7
	KY0/3pgoWqBloX7b60D8JWDFl6tiTYHIPNKkKhOUpHghEqtovd6iwOh1CKzu65GoGCX//f8A27jBQ
	UFmlxLUvVZgnet12z2Wq7U+04WerPVqXD2sr7RbN0napUx7JOAu31BQGcxTNgaRtgBpm7fipSi3+M
	YP2bdS1MzJ24VIFyCx1Q/byGl0no6iIvCCwoqLsKya1zJxQAlzfHbk44Oa7gzIyv6dqiPg8zZY53N
	EnjDcfd58Ttu1Kw5SarJac7sFhgfou3oCkq3MlJhEe1UtQ6AQdibsXmCjmKPwfVf0ibSSzYfRPNxs
	vjEuM6Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfLo-0000000FYz7-0uNa;
	Thu, 10 Dec 2026 14:42:28 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfLl-0000000FYyi-3GxK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:42:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796913746; x=1828449746;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=jBUgSI3holcHkGvuA0LgNNvqqNxynqC287aYInVvxHE=;
  b=SLxOir/gKjgI5jo4r4y/m1jP+t4tceMk/apXz1DawbTuRMKX8FM5b75y
   3zaJRpNpiD0nnOXGLsZ8miYVbA912fdsXb+WM4XP7j7NNQA0ZSSPVUAwl
   TJiLcrGQ1wc7m5olcdDiW0K8nSYVSymqwW6C57Ju4EuAQ5Sd+OpLqsr6P
   /p27JAaQa2dIwwoRCBCXywvELy2YCNCbyjp2sSv6cqzS85NQNCPqNMef3
   C8Qn7aujyD/xKScl+x2acxcboXHo/KVc4/G4JvgcVVVN5ynQ93YFEn2Dh
   VSR/g9iTTTCCKu4Ob2wOqzw6jrhFmISHR8vvIbvTzOvSeFrEj2cD3xLeR
   A==;
X-CSE-ConnectionGUID: Vwkepp2SThC5AjDGIrHpxA==
X-CSE-MsgGUID: SFtF3feWQq2UDtwIr4F7Kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5817399"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5817399"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:42:25 -0800
X-CSE-ConnectionGUID: PbMVZimJTFutlHzBrcqXuw==
X-CSE-MsgGUID: EaWlLSDTQpWOnZ9LGJAPZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15621767"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:42:21 -0800
Date: Thu, 10 Dec 2026 16:42:18 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Lee Jones <lee@kernel.org>, Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v3 01/14] gpio: regmap: use the correct number for
 .ngpio_per_reg
Message-ID: <axq6Slu-9snX-bjU@ashevche-desk.local>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-2-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209155314.2686390-2-mwalle@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_064225_885667_A4677BB5 
X-CRM114-Status: UNSURE (   9.13  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.0 (-----)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 04:52:59PM +0100, Michael Walle wrote:
> Setting .ngpio_per_reg to 0 means that gpio-regmap assumes there is only
> one register. If the number of GPIOs comes from gpiochip_get_ngpios()
> config->ngpio is still 0 and it's taking over the wrong number.
> 
> Fix it by using chip->ngpio, which uses either config->ngpio or
> gpiochip_get_ngpios().

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko



