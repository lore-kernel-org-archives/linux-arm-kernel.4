Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE25A606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E2YWQc6s;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rsAT9O2Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vkXheD+MLabEOyuxW/kZjRY77s/c4shKHDBXG1UN0CQ=; b=E2YWQc6soM08OY/BYhfttD/nLh
	bo1PLkZy7zPzqf9NrXn638MhRVaqqRCe1/9XVT0QrRIrWJEYyQ1AdihcRwEtxRr19QT+O2o1s8ezO
	lIP60qm9bVXoiEmY6+e5ouQ73kvmNzAn/bVIgBb1ojskdBNuRZBV7NRjud6Xq4Rtz68TUS3p1kL30
	SkZaqMwpgSOiimd7xX/UmNh7Zb1i+PqucGv2ppcCFrs6NMJrO1SSZCxnvHnu/stJxBOC7nICUH21j
	h4HFWGow6ZAubqrsfGj5nWeuudAwLzLYF8lkpvL7m2CVKl/edrU/Jyei5E5gHrv7vt1qBwnbb0ZOT
	Q6chu7YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6lt-00000007mPW-1nR0;
	Mon, 14 Dec 2026 14:11:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6ls-00000007mPL-2LxP;
	Mon, 14 Dec 2026 14:11:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF0CF415BF;
	Mon, 14 Dec 2026 14:11:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E52BA1F01564;
	Mon, 14 Dec 2026 14:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797257479;
	bh=vkXheD+MLabEOyuxW/kZjRY77s/c4shKHDBXG1UN0CQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=rsAT9O2YIdrTkmj8b4C0eC0lI6k9E+t0eZTDXLrkhSVAfaNOXp8Ya6RglIBWamm25
	 85T0xtJCEBo3S5fKK5HPSmDfQpBVAuTRXj8iP9WzKgiLbYlBG18k4iDnbx2S0iW1ye
	 EOXuzADtawPzL5lqR/B23ZKlxgs0Fs4CP7K8JbKk=
Date: Mon, 14 Dec 2026 15:04:32 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Heiko Stuebner <heiko@sntech.de>,
	Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-samsung-soc@vger.kernel.org" <linux-samsung-soc@vger.kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	"linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Neal Gompa <neal@gompa.dev>, Xu Yang <xu.yang_2@nxp.com>,
	"asahi@lists.linux.dev" <asahi@lists.linux.dev>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	Fabio Estevam <festevam@gmail.com>
Subject: Re: [PATCH v3] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Message-ID: <2026121416-glazing-reprint-87d0@gregkh>
References: <a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 02:10:36AM +0000, Thinh Nguyen wrote:
> struct dwc3_properties holds all glue-overridable properties, but glue
> drivers can only set needs_full_reinit and gsbuscfg0_reqinfo.
> 
> Replace the properties value in struct dwc3_probe_data with a
> fixup_properties() hook. The core calls it after reading the DT
> properties, so glue drivers can set properties that DT does not
> provide, or override DT values, including clearing them, to correct
> broken SoC settings. Convert imx, ls1028a and qcom to the hook.
> 
> Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> Tested-by: Xu Yang <xu.yang_2@nxp.com> # dwc3-imx.c
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Acked-by: Sven Peter <sven@kernel.org>
> Tested-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Reviewed-by: André Draszik <andre.draszik@linaro.org>
> ---
>  Changes in v3:
>  - Rebase on Greg's usb-testing branch, which has patches 1-2 of v2
>  - Remove DWC3_DEFAULT_PROPERTIES from the new dwc3-rockchip glue
>  - Link to v2: https://lore.kernel.org/linux-usb/cover.1796406074.git.Thinh.Nguyen@synopsys.com/

I get the following build error with this applied:

  CC [M]  drivers/usb/dwc3/dwc3-generic-plat.o
drivers/usb/dwc3/dwc3-generic-plat.c:280:10: error: ‘const struct dwc3_generic_config’ has no member named ‘properties’; did you mean ‘fixup_properties’?
  280 |         .properties = DWC3_DEFAULT_PROPERTIES,
      |          ^~~~~~~~~~
      |          fixup_properties
drivers/usb/dwc3/dwc3-generic-plat.c:280:23: error: ‘DWC3_DEFAULT_PROPERTIES’ undeclared here (not in a function)
  280 |         .properties = DWC3_DEFAULT_PROPERTIES,
      |                       ^~~~~~~~~~~~~~~~~~~~~~~



