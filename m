Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08D4606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rHKFAmIf;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Ejc3o1p0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ruKY78bsshqwuXsViSd7B46TxDjpyQbaGsJAEl4xLIo=; b=rHKFAmIfvlN6+q37XwQRdFSUeA
	aOoHWCxh2L6V6uZYKCQ4Pu+h3zGmwQ7b9EGZgw7qtZdhv24k+ccKm0DIpyA7LZ1fvSS9Zq9mzsBMV
	L0R0cVaDZ/3bq5hmnPkhiDpJ2oFjdaVk7wFFOTFZvTzlGBEqPwBWEe1RS4P4FuYn2dFv96KfcMgxB
	943rcCzD0J2GuObciVLuILLivC/vzmP0mRD2cF2UfdJ9FsPWVsv38jKCyn2en19Tuvy8kyaPxb7As
	0xFQgCPV/4T8R6AOIPLjnT226lbbkoCD9puywcX2B+jpj0gGwJyI9ey5MU1DydyHLMMNytXPtjfFf
	Ftw/TvwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xah39-00000007cgh-21W8;
	Mon, 07 Dec 2026 22:19:11 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xah36-00000007cgJ-2xJd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 22:19:10 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c5235be7be9so566954466b.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 14:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796681946; x=1797286746; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruKY78bsshqwuXsViSd7B46TxDjpyQbaGsJAEl4xLIo=;
        b=Ejc3o1p0pVjXZAOQAguZadiEqo/UXVBp3h3vveE1VWfXJsS2tNu1iz08yfGyLlyZ0S
         DDWwe+TAA3gMMm5aPWi7Dbq7OyydzR/KvbNizi8TfBEHn0s3kZzSyWTGf0qtuW8WjdSC
         N6f1vmQa1E7AWlyklkopIeLUu5kspj1cjuglU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681946; x=1797286746;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ruKY78bsshqwuXsViSd7B46TxDjpyQbaGsJAEl4xLIo=;
        b=xHVumyw6o0v9LorIS1FrYfPtgqccIPxiw7jOApNcI1cc6WYZ8Gk0dbb5iWwc+blHW2
         8jZZrvWaNXDyEiqtCGmAOGB6TRu5U7RpldUQUw0HzT3J4jaIZH9QAFryqWJdCQUVV8Ji
         LNoayL1e/G2N0m/Clr8WSEn/9Jd2dygbtOVEoC3myy/NZFWV9WQk0iU6Dc1Qe4aqkhmH
         nGZbVQOJQPviszNiRHQ5Furv/7Wfs1L2DxUSP/rJk5LfK5GqG83bZrflZBa7lBm7MGJ5
         X+SGrKMD13XzX8J98BoqDI/aC0URJc0R9i7F6jWGoaVpv2+QOCqg1pKxOzLJu/oMca3a
         SbSg==
X-Forwarded-Encrypted: i=1; AL+hErHTBxxYyfKmToPvCqFPMY3RcK4r1mvzQP1uSimKOso2+srERRCiPcHy5m/huyNVN/0HG8Yng+JZPn/xoY2taXGh@lists.infradead.org
X-Gm-Message-State: AB4q+uGstLnG3Cfjqx2M5xENVS2dxP0pQDbGsCa2lA+kCQSL6FdQY+rl
	3M2lVFGHN7ynrbCoj6A79kYVH1JWrEdjs4b8uC0TSUDgPB/UeV4vVBFlQ+PtF/BVHCJrZMLUSIe
	52fAruKbt
X-Gm-Gg: AZFdTZeFS9V8mGhuZhrnQ8R1KdWrTHJQ4SssKKnJXLr0gTYVAAbR/ckkmcz7mZA11MQ
	vQv0umcjV8v4ntcWnEIeB1T2MM7j9Oh2cLdNlkxdDObT2f/hORAv+Q0b9J3YQDzJ/t/8KexvtpH
	hj0bGd3dFrhe04joKXaudArHHYHsZ1tWrAvZCloBPL+XsHJD20gP1BxQ+Dtp8/oRxPIAg7Fwz58
	iVFRfPiOfCCXyCnQ2bWmX3yysCfS9S6tR7oPIwwFjhUYFufn2V/RYdQFIBguBIYPJ/IQAPSxWnn
	rEXU8ZPackfaxvDeLaFTxXdkCrTGYY/dlFpmRWJZf65Qc5TYkQ12JNfGmEUuYg+42PHU1c/cJfT
	nE9FUKYXEJ+vLwkVniPSsz+NCJHDTVChLC4sqA/1C1C0+efiFVP9+JmemZQqHT6PZTURg4KvxcM
	la8Um1sNUIzJDUKzyUjzZIGLs09ytTVEZpJfSwDBM0slMoYNEwzf0881/HAJuIMrdsZjEpN3P/M
	L44pAfwJGgFMlJI+RgMxoIyRTu1yJBU/wB8N8OddxwmsSr3XG+QiT4QSeZE0Pagx3YlcM6JlQaW
	FuJ3+zGPdt/CEXVeHwIiT3GHt0JnCiu16ENgdUQ3ujM0ix5X/tS4Bo8pJVs6/4otgGblSpUGVXw
	YAmrKVgJNPXTvhg==
X-Received: by 2002:a17:907:9349:b0:c52:48c3:7289 with SMTP id a640c23a62f3a-c5262470de2mr710209266b.15.1796681945983;
        Mon, 07 Dec 2026 14:19:05 -0800 (PST)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com. [209.85.128.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64c040sm457113366b.81.2026.12.07.14.19.04
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:19:04 -0800 (PST)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so38586945e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 14:19:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZiTAzHxOIGkxdp3Po0Ois3U6PagSnDvzJgSR7l7lRfSLBVfwIhKXoEkb7PlUGO5lKuEIDRn7OlvGS0UKw6+V1@lists.infradead.org
X-Received: by 2002:a05:600c:3b04:b0:4bb:db77:2a5f with SMTP id
 5b1f17b1804b1-4bbeb8bcf84mr226170615e9.28.1796681943713; Mon, 07 Dec 2026
 14:19:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261023235408.3063350-1-dianders@chromium.org>
 <20261023165211.v2.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid> <CABb+yY3KCJkdVZ6Q0bHFKXYCmW=7-HVQATBTqMv+FJcAvD4ynw@mail.gmail.com>
In-Reply-To: <CABb+yY3KCJkdVZ6Q0bHFKXYCmW=7-HVQATBTqMv+FJcAvD4ynw@mail.gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 7 Dec 2026 14:18:52 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VTOhySvhz5dzBUJQi9AdBu02xgP_SZMFWEjL8ncuHbBg@mail.gmail.com>
X-Gm-Features: Aa3M54oMgRGlk6zuA5omvUB2EetTx5vkhzx9eA3wQIXw7MmqctYPgMs9QG0lgCo
Message-ID: <CAD=FV=VTOhySvhz5dzBUJQi9AdBu02xgP_SZMFWEjL8ncuHbBg@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox driver
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Joonwon Kang <joonwonkang@google.com>, Subhash Jadavani <sjadavani@google.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Brian Norris <briannorris@chromium.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_141908_841524_84F3DBF6 
X-CRM114-Status: GOOD (  36.08  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jassi,

On Sun, Dec 6, 2026 at 9:24 AM Jassi Brar <jassisinghbrar@gmail.com> wrote:
>
> > +config GOOG_MBA_MBOX
> > +       tristate "Google Tensor MBA Mailbox"
> > +       help
> > +         An implementation of the Google MailBox Array (MBA) driver present in
> > +         Google Tensor SoCs starting with Laguna (G5). It is used for
> > +         inter-processor communication between the application processor and
> > +         co-processors.
>
> Add `depends on ARCH_GOOGLE || COMPILE_TEST`, `depends on OF`, and
> `depends on HAS_IOMEM` so this DT-only driver isn't exposed
> unconditionally on all architectures / non-OF configs.

Done in v3.


> > +       bool queue_mode;
> > +
> > +
> double blank line. checkpatch would catch such issues

Removed in v3.


> > +#undef TRACE_INCLUDE_PATH
> > +#define TRACE_INCLUDE_PATH ../drivers/mailbox
>
> Relative to include/trace/define_trace.h, the kernel root is ../../,
> and not ../, right?

Right, ../drivers/mailbox only happened to work because -Iinclude is on
the compiler search path. Fixed to ../../drivers/mailbox in v3.


> > +#include <linux/mfd/syscon.h>
> > +#include <linux/regmap.h>
>
> Aren't <linux/mfd/syscon.h> and <linux/regmap.h> unused? You may need
> to directly include <linux/bits.h>, <linux/device.h> etc

Yes, those were leftovers from the downstream driver. Removed the unused
headers and cleaned up the direct includes in v3.


> > +#define CLIENT_MBA_IP_VER              0x30
> > +#define CLIENT_NUM_MSG_REG             0x34
> ...
> > +#define MBA_IP_INCREMENTAL_VER_MASK    0xffff
>
> Many of these macros are unused. Perhaps more platforms' support is upcoming?

Yes, some are for newer IP versions or the secondary doorbell bank that
aren't supported yet, and were left over from the downstream driver.
Removed the unused macros for now; they can be added back when support
for those features lands.


> > +       int i;
>   nit: `unsigned int i` to match `reqs_completed` (same in
> goog_mba_handle_rx_interrupt).

Done (and in goog_mba_mbox_init() as well).


> > +       struct goog_mba_rx_msg msg = {
> > +               .payload = goog_mbox->rx_buffer,
> > +               .payload_words = goog_mbox->rx_payload_words,
>
> hmm... the payload can be upto 256, right?  If so, it truncates 256 to
> 0 because goog_mba_rx_msg.payload_words is u8. Maybe have a second
> look at all u8 defines.

Right. 256 overflows u8 to 0. Changed payload_words to u16 in both
struct goog_mba_tx_msg and struct goog_mba_rx_msg (those were the only
two u8 fields in the driver), and added a sanity check that the hardware
buffer size is at most 256 words.


> > +       if (goog_mbox->queue_mode) {
> > +               goog_mbox->rx_idx = (goog_mbox->rx_idx + goog_mbox->rx_payload_words) %
> > +                                   goog_mbox->msg_buffer_words;
>
> with this, wouldn't trace_goog_mba_process_q_rx log the NEXT slot's index?

Yes, it should be traced before advancing rx_idx (matching send_data_q).
Fixed in v3.


> > +       if (msg) {
> > +               struct goog_mba_tx_msg *mba_msg = msg;
> > +
> > +               payload_words = mba_msg->payload_words;
> > +               payload = mba_msg->payload;
> > +               is_init = mba_msg->init;
> > +       }
>
> maybe also validate with  if (payload_words && !payload) return -EINVAL;  ?

Done in v3 (along with rejecting the init flag outside queue mode, and
guarding memcpy() in the tracepoints so zero-payload transfers don't
call memcpy(..., NULL, 0)).


> > +       if (goog_mbox->active_chans++ == 0) {
> > +               writel(ENABLE_HOST_AUTO_ACK | CLIENT_IRQ_MASK_MSG_INT | CLIENT_IRQ_MASK_ACK_INT,
> > +                      goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
>
> In queue mode, should we really unmask MSG_INT for TX-only mailboxes?
> or ACK_INT for RX-only mailboxes?
> I would use Gemini-Neon,  you perhaps Plutonium ;) , to enumerate
> various configurations and have a close look at the state-machines.

Right, in queue mode we should only enable ACK_INT (plus
ENABLE_HOST_AUTO_ACK) on TX-only mailboxes and only MSG_INT on RX-only
mailboxes, while keeping both enabled for non-queue mailboxes (which can
be half-duplex or bidirectional doorbells).

Doing a closer walk through the queue-mode state machine also turned up
a few related edge cases that I fixed in v3:
- Mask CLIENT_IRQ_STATUS in goog_mba_isr() to the enabled direction bits
  so a raw status bit for an unused direction is never dispatched (in
  particular, dispatching a spurious MSG_INT on a TX-only queued mailbox
  after chans[0] is freed while another slot is active would dereference
  a NULL chans[0].cl), and bound the queued RX drain loop to one full
  hardware queue per IRQ.
- In goog_mba_handle_tx_interrupt(), take goog_mbox->lock with
  spinlock_irqsave (safe under threadirqs), pop all completed tx_fifo
  entries into a staging array under the same lock acquisition that
  updates goog_mbox->outstanding_msgs (avoiding a window where
  tx_fifo_rd_idx lags outstanding_msgs), and leave
  goog_mbox->outstanding_msgs unchanged if hardware reports an
  unexpectedly larger count.
- Track active channels in a bitmap under goog_mbox->lock so
  goog_mba_shutdown() can reject late sends (including from an in-flight
  ISR's tx_tick()/msg_submit()), clear any in-flight tx_fifo entries
  belonging to the channel being freed, synchronize_irq() if other
  channels remain active, and clear CLIENT_IRQ_CONFIG then poll
  CLIENT_OUTSTANDING_MSG == 0 when the last channel shuts down.
- In goog_mba_startup(), when active_chans transitions from 0 to 1,
  fail with -EBUSY if hardware still reports outstanding TX messages,
  reset tx_fifo/tx_idx/rx_idx while the IRQ is disabled, clear any stale
  ACK_INT (leaving MSG_INT intact), and write CLIENT_IRQ_CONFIG.
- In queue mode, write TX init messages at slot 0 (and reject
  overlapping init/regular sends while an init or prior TX message is
  in flight), and add a reset_queue output flag to struct
  goog_mba_rx_msg so clients can reset rx_idx to 0 on a remote reset.


> > +       index = (res.start & 0x1ffff) / 0x1000;
>
> maybe avoid magic constants. Also should this requirement be somehow
> specified in the DT binding?

Taking a closer look at this caught a bug too: masking the translated
physical address with 0x1ffff breaks on MBA instances whose client
region base is not 128 KiB aligned (such as GSA and some Aurora
instances on Laguna). In v3, I read the untranslated child reg offset
via of_property_read_u32_index(np, "reg", 0, ...), divide by a named
CLIENT_REG_STRIDE (0x1000) constant with alignment and global-register
bounds checks, and documented the 0x1000-byte stride and index mapping
in the DT binding.


> > +       ret = devm_request_irq(dev, goog_mbox->irq, goog_mba_isr,
> > +                              IRQF_NO_SUSPEND | IRQF_NO_AUTOEN,
> > +                              NULL, goog_mbox);
> > +       if (ret)
> > +               return dev_err_probe(dev, ret, "%pOFP: Failed to request interrupt\n", np);
>
> I think it would be neater to move the irq-request after setting up
> buffers and locks, and just before registering the controller.

Done in v3 (this also ensures devm teardown frees the IRQ before
rx_buffer and tx_fifo).


> > +       if (platform_get_resource(pdev, IORESOURCE_MEM, 1)) {
> > +               mba->global_iomem = devm_platform_ioremap_resource(pdev, 1);
>
> Feels like we can avoid looking up IORESOURCE_MEM index 1 twice

In v3, to address Krzysztof's feedback on the DT binding, the global
register region is now required for google,lga-mailbox-array (we can
make it optional later if/when newer SoCs without global registers are
added). That lets goog_mba_probe() map it in a single
devm_platform_get_and_ioremap_resource(pdev, 1, &global_res) call and
also gives us the size for bounds-checking global register reads.


> > +static struct platform_driver mba = {
>
> How about `goog_mba_driver` instead of generic 'mba', for consistency ?

Done in v3.


> > +#include <linux/types.h>
> > +
>
> a top-level kernel-doc header for structures here?

Added top-level kernel-doc headers for the structs in goog-mba-message.h
(and goog-mba-priv.h) and verified with scripts/kernel-doc -none -Wall.


> > +       /** @payload_words: The number of 32-bit words in the payload. */
> > +       u8 payload_words;
>
> HW and DT bindings allow up to 256 words, but u8 can carry only upto
> 255. similarly in rx_msg.

Changed both to u16 in v3 as noted above.

Thanks for the review! I'll send v3 shortly.

-Doug

