<%@ Page Title="Product Review" Language="C#" MasterPageFile="~/HeaderFooter.Master" AutoEventWireup="true" 
    CodeBehind="ProductReview.aspx.cs" Inherits="MWM_webform.Public_pages.ProductReview" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../css/ProductReview.css" rel="stylesheet" />
     <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="review-container">
        <h1>Review Product</h1>
        
        <div class="product-info">
            <asp:Image ID="imgProduct" runat="server" CssClass="product-image" />
            <div class="product-details">
                <h2><asp:Literal ID="litProductName" runat="server" /></h2>
                <p>Order #<asp:Literal ID="litOrderID" runat="server" /></p>
            </div>
        </div>

        <div class="review-form">
            <div class="form-group">
                <label>Rating</label>
                <div class="rating-stars">
                    <asp:HiddenField ID="hfRating" runat="server" Value="0" />
                    <span class="star" data-value="1"><i class="far fa-star"></i></span>
                    <span class="star" data-value="2"><i class="far fa-star"></i></span>
                    <span class="star" data-value="3"><i class="far fa-star"></i></span>
                    <span class="star" data-value="4"><i class="far fa-star"></i></span>
                    <span class="star" data-value="5"><i class="far fa-star"></i></span>
                </div>
                <!-- Add this instead -->
                    <asp:CustomValidator ID="cvRating" runat="server" 
                        ErrorMessage="Please select a rating" 
                        Display="Dynamic" 
                        CssClass="validation-error"
                        ClientValidationFunction="validateRating"
                        OnServerValidate="cvRating_ServerValidate"></asp:CustomValidator>
            </div>

            <div class="form-group">
                <label for="txtReviewTitle">Review Title</label>
                <asp:TextBox ID="txtReviewTitle" runat="server" CssClass="form-control" MaxLength="100" placeholder="Summarize your review"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvReviewTitle" runat="server" ControlToValidate="txtReviewTitle"
                    ErrorMessage="Review title is required" Display="Dynamic" CssClass="validation-error"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label for="txtReviewText">Your Review</label>
                <asp:TextBox ID="txtReviewText" runat="server" TextMode="MultiLine" Rows="5" 
                    CssClass="form-control" placeholder="Share your experience with this product"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvReviewText" runat="server" ControlToValidate="txtReviewText"
                    ErrorMessage="Review text is required" Display="Dynamic" CssClass="validation-error"></asp:RequiredFieldValidator>
            </div>

            <div class="form-actions">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit Review" CssClass="btn-submit" OnClick="btnSubmit_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-cancel" CausesValidation="false" OnClick="btnCancel_Click" />
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function validateRating(source, args) {
            var ratingValue = $('#<%= hfRating.ClientID %>').val();
            args.IsValid = (ratingValue !== "" && ratingValue !== "0");
        }

        $(document).ready(function () {
            // Initialize with 0 rating
            var currentRating = $('#<%= hfRating.ClientID %>').val();

        // Highlight stars if returning to page with existing rating
        if (currentRating > 0) {
            $('.rating-stars .star').each(function () {
                if ($(this).data('value') <= currentRating) {
                    $(this).html('<i class="fas fa-star"></i>');
                } else {
                    $(this).html('<i class="far fa-star"></i>');
                }
            });
        }

        // Star click handler
        $('.rating-stars .star').click(function () {
            var value = $(this).data('value');
            $('#<%= hfRating.ClientID %>').val(value);

            // Update all stars
            $('.rating-stars .star').each(function () {
                var starValue = $(this).data('value');
                if (starValue <= value) {
                    $(this).html('<i class="fas fa-star"></i>');
                    $(this).css('color', '#ffc107'); // Gold color for selected stars
                } else {
                    $(this).html('<i class="far fa-star"></i>');
                    $(this).css('color', '#ccc'); // Gray color for unselected
                }
            });

            // Force validation update
            if (typeof ValidatorUpdateDisplay !== 'undefined') {
                ValidatorUpdateDisplay(document.getElementById('<%= cvRating.ClientID %>'));
            }
        });

        // Hover effects
        $('.rating-stars .star').hover(
            function() {
                var hoverValue = $(this).data('value');
                $('.rating-stars .star').each(function() {
                    if ($(this).data('value') <= hoverValue) {
                        $(this).css('color', '#ffc107');
                    }
                });
            },
            function() {
                var currentValue = $('#<%= hfRating.ClientID %>').val();
                $('.rating-stars .star').each(function () {
                    var starValue = $(this).data('value');
                    if (starValue > currentValue) {
                        $(this).css('color', '#ccc');
                    }
                });
            }
        );
    });
    </script>
</asp:Content>